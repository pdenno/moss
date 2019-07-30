// Purpose: Exercise various mouse events. 
// TODO:  - Study the layering and all the "possible properties"
//        - Study this/new.

// Arrays of possible properties, these correspond to the HTML checkboxes
var theTargets = new Array('target', 'relatedTarget', 'currentTarget', 'originalTarget', 'srcElement',
                           'fromElement', 'toElement');

var theMouse = new Array('clientX', 'clientY', 'x', 'y', 'layerX', 'layerY', 'screenX', 'screenY', 'offsetX',
                         'offsetY', 'pageX', 'pageY', 'which', 'button', 'detail', 'wheelDelta' );

var theKeys = new Array('modifiers', 'which', 'keyCode', 'charCode', 'isChar', 'shiftKey', 'shiftLeft',
            	        'metaKey', 'altKey', 'altLeft', 'ctrlKey', 'ctrlLeft' );

var theType = new Array('type', 'eventPhase', 'bubbles', 'cancelable', 'cancelBubble', 'detail', 'returnValue',
 	                'timeStamp', 'view' );

// Register for various events.
function addEvents(method,capture)
  // METHOD is 'on' 'listener' 'attach' 'mouseover' and 'keyup' 
  // CAPTURE is boolean. If not specified, I suppose it is false.
{
	// Detection browsers incapable of attach... (POD looks like Firefox is one of them).
	if ((method == 'listener' && !document.addEventListener) || (method == 'attach' && !document.attachEvent))
	{      alert('Your browser does not support this event registration model.'); return; }
	var infostring;
	//  keyup is added to document, not to layers.
	if (method == 'keyup') { document.onkeyup = clicktest; infostring = 'keyup added to document'; }
	// else add event to layers 1-3
	else
	{
		for (var i=1;i<4;i++)
		{
			if (method == 'mouseover' && i != 3) continue;
			var x = new getObj('ev'+i); // You can get objects by their html id.
			switch (method) {
				case "on":
					x.obj.onmouseup = clicktest; // POD This is registering a callback. 
					if (x.obj.captureEvents) x.obj.captureEvents(Event.MOUSEUP);
					infostring = 'onmouseups added';
					break;
				case "listener":
					x.obj.addEventListener('mouseup',clicktest,capture);
					infostring = 'Event listeners added';
					break;
				case "attach":
					x.obj.attachEvent('onmouseup',clicktest2);
					infostring = 'Events attached';
					break;
				case "mouseover":
					x.obj.onmouseover = clicktest;
					infostring = 'mouseover added to ev3 only';
					break;
			}
		}
	}
	// Change text color of related td (the 'Yes') 
	var theId = (method == 'listener') ? method + capture : method;
	var y = new getObj(theId);
	if (y.style) y.style.color = '#cc0000';
	alert(infostring);
}

// Remove the various event registrations
function removeEvents(method,capture)
  // METHOD is 'on' 'listener' 'attach' 'mouseover' and 'keyup' 
  // CAPTURE is boolean. If not specified, I suppose it is false.
{
	if ((method == 'listener' && !document.addEventListener) || (method == 'attach' && !document.attachEvent))
	{ alert('Your browser doesn\'t support this event model'); return; }
	var infostring;
	if (method == 'keyup')
	{ document.onkeyup = null; infostring = 'keyup removed from document'; 	}
	else
	{
		for (var i=1;i<4;i++)
		{
			var x = new getObj('ev'+i);
			switch (method) {
				case "on":
					x.obj.onmouseup = null;
					if (x.obj.releaseEvents) x.obj.releaseEvents(Event.MOUSEUP);
					infostring = 'onmouseups removed';
					break;
				case "listener":
					x.obj.removeEventListener('mouseup',clicktest,capture);
					infostring = 'Event listeners removed';
					break;
				case "attach":
					x.obj.detachEvent('onmouseup',clicktest2);
					infostring = 'Events detached';
					break;
				case "mouseover":
					x.obj.onmouseover = null;
					x.obj.onmouseout = null;
					infostring = 'mouseover removed';
					break;
			}
		}
	}
	var theId = (method == 'listener') ? method + capture : method;
	var y = new getObj(theId);
	if (y.style) y.style.color = '#DEE7F7';
	alert(infostring);
}

// The main test function. Set bg of target to red, alert some stuff, set bg back to white
function clicktest(e)
{
	if (!this.style)
	{
		this.bgColor = '#cc0000';
	}
	else
	{
		this.style.backgroundColor = '#cc0000';
		this.style.color = '#ffffff';
	}
	if (!e) e = window.event;
	var string = printInfo(e);
	alert(string);
	if (!this.style)
	{
		this.bgColor = '#ffffff';
	}
	else
	{
		this.style.backgroundColor = '#ffffff';
		this.style.color = '#666666';
	}
	if (self.routeEvent) routeEvent(e);
	return false;
}

// Print out property information based on user checking of form
function printInfo(e)
{
	var printstring = '';
	if (this.id) printstring +=	'Event is now in layer ' + this.id + '\n\n';
	var possibilities = document.forms[0].elements;
	for (var i=0;i<possibilities.length;i++)
	{
		if (possibilities[i].checked)
		{
			var thearray = self[possibilities[i].name];
			for (var j=0;j<thearray.length;j++)
			{
				var current = e[thearray[j]];
				var curr = typeof current;
//				alert(thearray[j] + ' is ' + curr);
				if (curr == 'undefined' || (curr == 'object' && !current)) continue;
				if (possibilities[i].name == 'theTargets')
				{
					var tag = (current.tagName) ? current.tagName : '[unknown tag]';
					var tagid = (current.id) ? current.id : '[no id]';
					printstring += '\n' + thearray[j] + ' = ' + tag + ' ' + tagid;

				}
				else
					printstring += '\n' + thearray[j] + ' = ' + current;
				if (possibilities[i].name == 'theMouse')
					setLayer(e);
			}
		}
	}
	if (!printstring) printstring = 'Alert required for example\nUse checkboxes to see useful information';
	return printstring;
}

// Set layer on mouse position
var isOpera = (navigator.userAgent.indexOf('Opera') != -1);
var isIE = (!isOpera && navigator.userAgent.indexOf('MSIE') != -1);

function setLayer(e)
{
	if (!e) e = window.event;
	var posx,posy;
	if (e.pageX || e.pageY)
	{
		posx = e.pageX;
		posy = e.pageY;
	}
	else if (e.clientX || e.clientY)
	{
		posx = e.clientX;
		posy = e.clientY;
		if (isIE)
		{
			posx += document.body.scrollLeft;
			posy += document.body.scrollTop;
		}
	}
	else return;
	var x = new getObj('testlayer');
	x.style.top = posy;
	x.style.left = posx;
}

// Special function to work around the 'this' problems in the MS event registration model. 
function clicktest2()
{
	var el = window.event.srcElement;
	el.style.backgroundColor = '#cc0000';
	el.style.color = '#ffffff';

	var string = printInfo(window.event);
	if (string) alert(string);
	alert('Event is now in layer ' + this.id + '\n\n' + string); // POD removed comment-out. Never seen.

	el.style.backgroundColor = '#ffffff';
	el.style.color = '#666666';
	return false;
}

// My DHTML micro-API, see http://www.xs4all.nl/~ppk/js/index.html?dhtmloptions.html
// POD It looks like this copes with missing capabilities in the DOM. Not sure how 'this' works, but
// note that this isn't returning a value, it is setting properties of 'this' and the caller does a 'new'.
function getObj(name)
{
  if (document.getElementById)
  {
  	this.obj = document.getElementById(name);
	this.style = document.getElementById(name).style;
  }
  else if (document.all)
  {
	this.obj = document.all[name];
	this.style = document.all[name].style;
  }

  else if (document.layers)
  {
	this.obj = getObjNN4(document,name);
	this.style = this.obj;
  }
}

function getObjNN4(obj,name)
{
	var x = obj.layers;
	var thereturn;
	for (var i=0;i<x.length;i++)
	{
		if (x[i].id == name)
		 	thereturn = x[i];
		else if (x[i].layers.length)
			var tmp = getObjNN4(x[i],name);
		if (tmp) thereturn = tmp;
	}
	return thereturn;
}

// End mini-API

function testIt()
{
	var x = new getObj('ev1');
	if (x.obj.onmouseup)
		x.obj.onmouseup();
	else
		alert('mouseup not yet defined');
}

// -->
