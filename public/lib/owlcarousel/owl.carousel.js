const dom = (function() {
	function createElement(tag, attributes, ...children) {
	  const element = document.createElement(tag);
	  setAttributes(element, attributes);
	  appendChildren(element, children);
	  return element;
	}
  
	function setAttributes(element, attributes) {
	  if (attributes === undefined) return;
	  for (const key in attributes) {
		element.setAttribute(key, attributes[key]);
	  }
	}
  
	function appendChildren(parent, children) {
	  for (const child of children) {
		parent.appendChild(typeof child === 'string' ? document.createTextNode(child) : child);
	  }
	}
  
	function on(element, event, selector, handler) {
	  if (typeof selector === 'function') {
		handler = selector;
		selector = null;
	  }
	  element.addEventListener(event, function(e) {
		if (selector !== null && e.target.matches(selector)) {
		  handler.call(e.target, e);
		}
	  });
	}
  
	function css(element, styles) {
	  for (const property in styles) {
		element.style[property] = styles[property];
	  }
	}
  
	return { createElement, on, css };
  })();