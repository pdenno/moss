

window.onload = function() {
     document.body.appendChild( rectangle(200,100,250,250,"blue","red") );
}

function rectangle(w,h,x,y,bg,bCol) {
  var rect = document.createElement("div");
  var style = rect.style;
  style.width = w +"px";
  style.height = h +"px";
  style.left = x +"px";
  style.top = y +"px";
  /*style.backgroundColor = bg;*/
  style.borderColor = bCol; // fixed
  style.position = "absolute";
  style.borderStyle = "solid";
  style.borderWidth = 1;
  style.fontSize = "18px";
  style.font = "Arial";
  rect.innerHTML = "<strong>Leg</strong><br/>start : date;";
  return rect; } 
