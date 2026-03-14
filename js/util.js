const qs = document.querySelector.bind(document)
const qsa = document.querySelectorAll.bind(document)
const byId = document.getElementById.bind(document)
const byClass = document.getElementsByClassName.bind(document)
const byName = document.getElementsByName.bind(document)
const byTag = document.getElementsByTagName.bind(document)

function isNil (x) {
  return !!(x === null || x === undefined)
}
function isHidden (elt) {
  return (elt.offsetParent === null)
}

function isVisible (elt) {
  return !isHidden(elt)
}

// get first elt by class
function fc (htmlClass) {
  if (isNil(htmlClass)) return
  return byClass(htmlClass)[0]
}

Element.prototype.byClass = function (htmlClass) {
  if (isNil(htmlClass)) return
  return this.getElementsByClassName(htmlClass)
}
Element.prototype.fc = function (htmlClass) {
  if (isNil(htmlClass)) return
  return this.getElementsByClassName(htmlClass)[0]
}
Element.prototype.byTag = function (tagName) {
  if (isNil(tagName)) return
  return this.getElementsByTagName(tagName)
}
Element.prototype.ft = function (tagName) {
  if (isNil(tagName)) return
  return this.getElementsByTagName(tagName)[0]
}

// get first elt by name
function fn (htmlName) {
  if (isNil(htmlName)) return
  return byName(htmlName)[0]
}

function elts (classOrId) {
  if (isNil(classOrId)) return
  return classOrId.startsWith('#')
    ? [byId(classOrId.substring(1))]
    : byClass(classOrId.substring(1))
}

// get elt by id
function id (htmlId) {
  if (isNil(htmlId)) return
  return byId(htmlId)
}

// run function on clicking Esc
// e.g. runFnOnEsc('.myPopupClass', fn1)
function runFnOnEsc (f) {
  if (isNil(f)) return
  const h = function (ev, elt) {
    if (ev.which === 27) {
      f()
    }
  }
  document.addEventListener('keyup', h, true)
}

function cladd (elt, classes) {
  if (elt && classes) {
    if (Array.isArray(classes)) {
      for (const c of classes) {
        elt.classList.add(c)
      }
    } else { elt.classList.add(classes) }
  }
}

function cldel (elt, classes) {
  if (elt && classes) {
    if (Array.isArray(classes)) {
      for (const c of classes) {
        elt.classList.remove(c)
      }
    } else { elt.classList.remove(classes) }
  }
}

function cltog (...args) {
  const elt = args[0]
  if (elt) {
    args.splice(0, 1)
    for (const c of args) {
      elt.classList.toggle(c)
    }
  }
}

function clswap (cssSelector, classes) {
  for (const elt of qsa(cssSelector)) {
    for (const c of classes) {
      if (elt.classList.contains(c[0])) {
        elt.classList.replace(c[0], c[1])
      } else {
        elt.classList.replace(c[1], c[0])
      }
    }
  }
}

function newElt (type) {
  if (isNil(type)) return
  return document.createElement(type)
}

function delChildren (element) {
  while (element.firstChild) {
    element.removeChild(element.firstChild)
  }
}

function addListener (elt, event, handler) {
  if (isNil(elt)) return

  if (!listenerExists(elt, event, handler)) {
    insertListener(elt, event, handler)
  }
}

function onclick (elt, handler) {
  if (isNil(elt)) return

  if (!listenerExists(elt, 'click', handler)) {
    insertListener(elt, 'click', handler)
  }
}

function attset (elt, attr, val) {
  if (elt) {
    if (elt.setAttribute) {
      elt.setAttribute(attr, val)
    }
  }
}

function attdel (elt, attr, val) {
  if (elt) {
    if (elt.removeAttribute) {
      elt.removeAttribute(attr, val)
    }
  }
}

function isStr (thing) {
  return (typeof thing === 'string') && thing.length >= 1
}

function get (obj = self, path, separator = '.') {
  if (isStr(path)) {
    const properties = Array.isArray(path) ? path : path.split(separator)
    return properties.reduce((prev, curr) => prev && prev[curr], obj)
  }
}

// run some function on an object, returns null if function doesn exist
// e.g. run(get(fc('menu1'),'parentNode.parentNode.classList'),'contains',['mx-4'])
function run (obj, funcString, arrayOfArgs) {
  try {
    return obj[funcString].apply(obj, arrayOfArgs)
  } catch (error) {
    return null
  }
}

const $ = {}
$.get = function (url, successFn, failureFn) {
  const r = new XMLHttpRequest()
  r.open('GET', url, true)
  r.onload = function () {
    if (r.status < 200 || r.status >= 400) {
      if (failureFn) failureFn(r)
    } else {
      successFn(r)
    }
  }
  r.onerror = function (r) { if (failureFn) failureFn(r) }
  r.send()
}
$.post = function (url, data, successFn, failureFn) {
  const r = new XMLHttpRequest()
  r.open('POST', url, true)
  r.onload = function () {
    if (!r.status || r.status < 200 || r.status >= 400) {
      if (failureFn) failureFn(r)
    } else {
      successFn(r)
    }
  }
  r.onerror = function (e) { if (failureFn) failureFn(r) }
  r.send(data)
}

// e.g. delay(3000).then(()=>alert('runs after 3sec'))
function delay (ms) {
  return new Promise((r, e) => setTimeout(r, ms))
}

// code adapted by me from
// https://stackoverflow.com/questions/11455515/how-to-check-whether-dynamically-attached-event-listener-exists-or-not#answer-47414605
// stores all added event listeners and copares them by their string
// representations. So anon functions work too. For two funcs to be equal they
// have to have same spaces and newlines inside.
const CustomEventStorage = []
function findRecordByElement (element) {
  /* Iterate over every entry in the storage object. */
  for (let index = 0, length = CustomEventStorage.length; index < length; index++) {
    const record = CustomEventStorage[index]
    if (element === record.element) {
      /* Return the record. */
      return record
    }
  }
  return false
}
function insertListener (element, event, listener, options) {
  let record = findRecordByElement(element)
  if (record) {
    record.listeners[event] = record.listeners[event] || []
  } else {
    record = {
      element,
      listeners: {}
    }
    record.listeners[event] = []
    CustomEventStorage.push(record)
  }
  record.listeners[event].push(listener.toString())
  element.addEventListener(event, listener, options)
}
function listenerExists (element, event, listener) {
  const record = findRecordByElement(element)
  if (record && event in record.listeners) {
    return !!~record.listeners[event].indexOf(listener.toString())
  }
  return false
}
function removeListener (element, event, listener, options) {
  const record = findRecordByElement(element)
  if (record && event in record.listeners) {
    const index = record.listeners[event].indexOf(listener.toString())
    if (~index) {
      record.listeners[event].splice(index, 1)
    }
    if (!record.listeners[event].length) {
      delete record.listeners[event]
    }
  }
  element.removeEventListener(event, listener, options)
}
