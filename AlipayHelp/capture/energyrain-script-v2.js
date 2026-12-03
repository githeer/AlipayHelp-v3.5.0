(function(){
  var D=document, W=window;
  function scan(doc){
    var bestGL=null, bestGLArea=-1, bestAny=null, bestAnyArea=-1, cvs=[];
    try { cvs=[].slice.call(doc.querySelectorAll('canvas')); } catch(_) { return; }
    for (var i=0;i<cvs.length;i++){
      var c=cvs[i], area=(c.clientWidth||c.width||0)*(c.clientHeight||c.height||0);
      var gl=null;
      try { gl=c.getContext('webgl2')||c.getContext('webgl')||c.getContext('experimental-webgl'); } catch(_) { gl=null; }
      if (gl){ if (area>bestGLArea){bestGLArea=area;bestGL=c;} }
      if (area>bestAnyArea){bestAnyArea=area;bestAny=c;}
    }
    return bestGL||bestAny;
  }
  var c=scan(D);
  if(!c){ try { var fs=[].slice.call(D.querySelectorAll('iframe')); } catch(_) { fs=[]; } for (var k=0;k<fs.length;k++){ try { var cd=fs[k].contentDocument; if (cd){ c=scan(cd); if(c) break; } } catch(_) {} } }
  if(!c) return 'canvas unavailable';
  if(W.__antForestRainV2) return 'already installed';
  W.__antForestRainV2=1;
  var st=W.__antForestRainStats={frames:0,samples:0,rects:0,taps:0,grid:0,mode:'hook',canvas:(c.width||0)+'x'+(c.height||0),css:(c.clientWidth||0)+'x'+(c.clientHeight||0),scale:'?',started:Date.now()};
  var Q=W.__antForestRainTapQueue||(W.__antForestRainTapQueue=[]);
  function toPage(x,y,scale){
    var r=c.getBoundingClientRect(), w=c.width||1, h=c.height||1, px, py;
    if (scale==='clip'){ px=((x+1)/2)*w; py=((1-y)/2)*h; }
    else if (scale==='norm'){ px=x*w; py=y*h; }
    else { px=x; py=y; }
    return [r.left+(px/w)*r.width, r.top+(py/h)*r.height];
  }
  function enqueue(x,y,scale){
    var p=toPage(x,y,scale);
    if(!(p[0]>2&&p[1]>2)) return;
    Q.push([Math.round(p[0]*10)/10, Math.round(p[1]*10)/10, Date.now()]);
    if(Q.length>80) Q.splice(0, Q.length-80);
  }
  function tapAt(pageX,pageY,target){
    var t={identifier:(Date.now()%1000000),target:target||c,clientX:pageX,clientY:pageY,pageX:pageX,pageY:pageY,screenX:pageX,screenY:pageY};
    function ev(type,act){
      var e=null, touch=null;
      try { touch=new Touch(t); } catch(_) { touch=null; }
      try { e=new TouchEvent(type,{bubbles:true,cancelable:true,touches:act&&touch?[touch]:[],targetTouches:act&&touch?[touch]:[],changedTouches:touch?[touch]:[]}); } catch(_) { e=null; }
      if(!e){ e=new Event(type,{bubbles:true,cancelable:true}); try { Object.defineProperties(e,{touches:{value:act?[t]:[]},targetTouches:{value:act?[t]:[]},changedTouches:{value:[t]}}); } catch(_) {} }
      (target||c).dispatchEvent(e);
    }
    ev('touchstart',true); setTimeout(function(){ ev('touchend',false); }, 15);
  }
  function fire(x,y,scale){
    var p=toPage(x,y,scale);
    enqueue(x,y,scale);
    var el=null;
    try { el=D.elementFromPoint(p[0],p[1]); } catch(_) { el=null; }
    tapAt(p[0],p[1],c);
    if (el && el!==c){ try { tapAt(p[0],p[1],el); } catch(_) {} }
    st.taps++;
  }
  function guessScale(xs,ys){
    var m=0;
    for (var i=0;i<xs.length;i++){ var ax=Math.abs(xs[i]), ay=Math.abs(ys[i]), v=ax>ay?ax:ay; if (v>m) m=v; }
    if (m<=1.6) return 'clip';
    if (m<=2.6) return 'norm';
    return 'px';
  }
  function boxes(d){
    try {
      var buf=null, off=0, len=0;
      if (d && d.buffer){ buf=d.buffer; off=d.byteOffset||0; len=Math.floor(d.byteLength/4); }
      else if (d && d.byteLength){ buf=d; off=0; len=Math.floor(d.byteLength/4); }
      if (!buf || len<12 || off%4) return [];
      var f=new Float32Array(buf,off,len), n=f.length, step=(n>600?4:2), xs=[], ys=[];
      for (var i=0;i+1<n;i+=step){ var x=f[i], y=f[i+1]; if (isFinite(x)&&isFinite(y)){ xs.push(x); ys.push(y); } if (xs.length>800) break; }
      st.samples+=xs.length;
      if (xs.length<6) return [];
      var scale=guessScale(xs,ys); st.scale=scale;
      var bins={}, key, b, out=[];
      for (var j=0;j<xs.length;j++){
        key=Math.floor(xs[j]/48)+','+Math.floor(ys[j]/48);
        b=bins[key];
        if(!b){ b=bins[key]={x0:xs[j],x1:xs[j],y0:ys[j],y1:ys[j],n:0}; }
        b.n++;
        if(xs[j]<b.x0)b.x0=xs[j]; if(xs[j]>b.x1)b.x1=xs[j];
        if(ys[j]<b.y0)b.y0=ys[j]; if(ys[j]>b.y1)b.y1=ys[j];
      }
      for (key in bins){
        b=bins[key];
        if (b.n<2) continue;
        out.push({x:(b.x0+b.x1)/2, y:(b.y0+b.y1)/2, w:b.x1-b.x0, h:b.y1-b.y0, scale:scale});
      }
      st.rects=out.length;
      return out;
    } catch(_) { return []; }
  }
  var lastCell={}, lastTapAt=0;
  // 页面出现后先等 2s：能量雨滴有出现动画，过早点击会点在还没成形的雨滴上。
  var delayMs=2000, startAt=Date.now()+delayMs;
  function process(list){
    if(!list||!list.length) return;
    st.frames++;
    var now=Date.now();
    if (now<startAt) return;
    for (var i=0;i<list.length;i++){
      var q=list[i], px, py;
      if (q.scale==='clip'){ px=((q.x+1)/2)*(c.width||1); py=((1-q.y)/2)*(c.height||1); }
      else if (q.scale==='norm'){ px=q.x*(c.width||1); py=q.y*(c.height||1); }
      else { px=q.x; py=q.y; }
      if (!(px>-20 && px<(c.width||0)+20 && py>-20 && py<(c.height||0)+20)) continue;
      var cell=Math.round(px/40)+','+Math.round(py/40), prev=lastCell[cell];
      if (prev && now-prev.t<420) continue;
      // 第一次看到的位置只记账、不点：等下一帧确认这滴已经成形并开始下落，避免点“刚冒出”的雨滴。
      if (!prev){ lastCell[cell]={y:py,t:now}; continue; }
      var moved=Math.abs(py-prev.y)>0.5;
      if (!moved) { lastCell[cell]={y:py,t:now}; continue; }
      lastCell[cell]={y:py,t:now};
      lastTapAt=now;
      fire(q.x,q.y,q.scale);
    }
  }
  function hook(P){
    if(!P) return;
    var names=['bufferSubData','bufferData'];
    for (var i=0;i<names.length;i++){
      var name=names[i], orig=P[name];
      if (!orig || orig.__afRainV2) continue;
      P[name]=make(name,orig);
      P[name].__afRainV2=1;
    }
    function make(name,orig){
      return function(){
        try {
          var data=null;
          if (name==='bufferSubData') data=arguments[2];
          else data=arguments[1];
          if (data && data.byteLength && data.byteLength>=48 && (!this || !this.canvas || !this.canvas.width || this.canvas===c || this.canvas.getContext)) {
            if (this && this.canvas && this.canvas.width) { c=this.canvas; st.canvas=(c.width||0)+'x'+(c.height||0); st.css=(c.clientWidth||0)+'x'+(c.clientHeight||0); }
            process(boxes(data));
          }
        } catch(_) {}
        return orig.apply(this, arguments);
      };
    }
  }
  hook(W.WebGLRenderingContext && W.WebGLRenderingContext.prototype);
  hook(W.WebGL2RenderingContext && W.WebGL2RenderingContext.prototype);
  var gi=0;
  var gridTimer=setInterval(function(){
    if (Date.now()<startAt) return;
    if (Date.now()-lastTapAt<3500) return;
    st.mode='grid';
    var r=c.getBoundingClientRect(), w=r.width||c.clientWidth||320, h=r.height||c.clientHeight||480;
    gi++;
    var ix=gi%3, iy=Math.floor(gi/3)%3;
    var gx=Math.round(w*0.28 + ix*w*0.22), gy=Math.round(h*0.45 + iy*h*0.15);
    tapAt(gx,gy,c);
    Q.push([gx,gy,Date.now()]); st.grid++;
    if (Q.length>80) Q.splice(0,Q.length-80);
  }, 260);
  W.__antForestRainStop=function(){ clearInterval(gridTimer); };
  return 'installed:'+st.canvas+'/'+st.css;
})()
