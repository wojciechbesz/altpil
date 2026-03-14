/* global Choices, Dropzone, Sortable, MicroModal */

function thing () { return document.body.dataset.thing }

function charsLeft (area) {
  if (area) {
    if (area && area.maxLength) {
      const msg = area.nextElementSibling
      const setCharsLeft = function () {
        msg.innerHTML = (area.maxLength - area.value.length) +
        ' characters left'
      }
      setCharsLeft()
      addListener(area, 'keyup', ev => {
        if (!(ev.target.value.length > area.maxLength)) {
          setCharsLeft()
        }
      })
    }
  }
}
charsLeft(fc('Blurb_'))
charsLeft(fc('Desc_'))

const platforms = id('platforms')
if (platforms) {
  const plCh = new Choices(platforms,
    {
      removeItemButton: true,
      noChoicesText: 'Type something to search for platform.'
    })
}

// const alternatives = id('alternatives')
// if (alternatives) {
//   var alCh = new Choices(alternatives,
//     {removeItemButton: true,
//      duplicateItemsAllowed: false,
//      noChoicesText: 'Type something to search for alternative.'})

//   addListener(alternatives,
//     'addItem',
//     function(ev) {
//       let u = urls['*U_SOFT'] + '/' + ev.detail.value
//       let onErr = e => alCh.removeActiveItemsByValue(ev.detail.value)
//       let onSucc = e => {
//         if (e.getResponseHeader("pagetype") !== "Thing"
//           || thing() === ev.detail.value )
//           onErr()
//       }
//       $.get(u,onSucc, onErr)
//     }, false)

//   // sortable.js on choices.js doesnt work BUMMER
//   // Sortable.create(alternatives.parentElement.children.item(1), {})
// }

// DROPZONE
Dropzone.autoDiscover = false

function tmpdir () { return document.body.dataset.tmpdir }
const urls = JSON.parse(document.body.dataset.urls)
for (const u in urls) { urls[u] = '/' + urls[u] }

const updImgOrder = () => {
  const a = []
  for (const e of id('dzimgs').byClass('dz-filename')) {
    a.push(e.firstChild.innerText)
  }
  const r = new XMLHttpRequest()
  r.open('POST', urls['*U_IMGUPORD'])
  const f = new FormData()
  f.append('*order', a.join('\n'))
  f.append('*tmpdir', tmpdir())
  r.send(f)
}

if (id('dzimgs')) {
  const dzi = new Dropzone('div#dzimgs', {
    url: urls['*U_IMGADD'],
    paramName: 'file',
    maxFilesize: 2,
    addRemoveLinks: true,
    acceptedFiles: 'image/*',
    params: { '*tmpdir': tmpdir() },
    previewTemplate: id('my-dz-template').innerHTML,

    init: function () {
      this.on('removedfile', file => {
        const r = new XMLHttpRequest()
        r.open('POST', urls['*U_IMGDEL'])
        const f = new FormData()
        f.append('*img', file.previewElement.dataset.newName)
        f.append('*tmpdir', tmpdir())
        r.send(f)
      })

      // called on page creation, then on each F5 refresh
      this.on('thumbnail', file => {
        // if newName exist it means it has been eet by 'success' handler,
        // so don't touch it. If it doesnt exist, it means user pressed F5,
        // so re-set it
        if (!file.previewElement.dataset.newName) file.previewElement.dataset.newName = file.name
      })

      const r = new XMLHttpRequest()
      r.open('GET', '/tmp/imgs/' + tmpdir() + '/order')
      const t = this
      r.onload = function (e) {
        if (r.status !== 200) return
        let p = r.responseText.split(/\r?\n/)
        p = p.filter(n => n)
        p.forEach(function (e) {
          t.displayExistingFile({ name: e }, '/tmp/imgs/' + tmpdir() + '/' + e + '_thumb.png')
        })
      }
      r.send(null)

      this.on('queuecomplete', updImgOrder)

      // when img is uploaded I return new name from server, then I set this
      // new name on each thumbnail
      this.on('success', function (file, imgName) {
        const fileuploded = file.previewElement.querySelector('[data-dz-name]')
        fileuploded.innerHTML = imgName
        // set new name on thumbnail
        file.previewElement.dataset.newName = imgName
      })

      this.on('error', function (file, message) {
        window.alert(message)
        this.removeFile(file)
      })
    }
  })
  Sortable.create(id('dzimgs'), {
    onSort: updImgOrder
  })
}
// once used, remove it, don't polute my html with it
id('my-dz-template')?.remove()

const logoElt = id('logo')
if (logoElt) {
  const logoCont = logoElt.parentElement
  const remLogoBu = logoCont.ft('button')
  const emptyText = logoCont.fc('ClickToUpLogo_')
  const logoUrl = '/tmp/imgs/' + tmpdir() + '/logo.png'
  function showEmptyContainer () {
    logoElt.value = ''
    logoCont.ft('img')?.remove()
    logoElt.disabled = ''
    remLogoBu.classList.remove('ib-')
    remLogoBu.classList.add('hid-')
    emptyText.classList.remove('hid-')
  }
  function displayLogo () {
    const img = document.createElement('img')
    img.style['border-radius'] = '0.7rem'
    img.style.width = '64px'
    img.style['margin-left'] = 'auto'
    img.style['margin-right'] = 'auto'
    // append some unique bullshit so browser refreshes image
    img.src = logoUrl + '?' + new Date().getTime()
    logoElt.after(img)
    logoElt.disabled = 'true'
    remLogoBu.classList.remove('hid-')
    remLogoBu.classList.add('ib-')
    emptyText.classList.add('hid-')
  }
  addListener(logoElt, 'change', () => {
    if (logoElt.files.length === 1) {
      if (logoElt.files[0].size > 2000000) {
        window.alert('File too big. Upload smaller image. Max image size is 2MB.')
        return
      }
      const d = new FormData()
      d.append('file', logoElt.files[0])
      d.append('*tmpdir', tmpdir())
      $.post(urls['*U_LOGOADD'], d, displayLogo)
    }
  })
  addListener(remLogoBu, 'click', e => {
    const d = new FormData()
    d.append('*img', 'logo.png')
    d.append('*tmpdir', tmpdir())
    $.post(urls['*U_IMGDEL'], d, showEmptyContainer)
  })
  $.get(logoUrl, displayLogo, showEmptyContainer)
}

// add error styling to choices.js
const pll = id('*Pl')
if (pll?.classList.contains('Error_')) {
  pll.fc('choices__inner').style.background = 'var(--red2)'
  pll.fc('choices__inner').style.border = 'var(--red6)'
  pll.fc('choices__input--cloned').style.background = 'var(--red2)'
  pll.fc('choices').style['border-width'] = '1px'
  pll.fc('choices').style['border-color'] = 'var(--red6)'
}

// if there were errors scroll to top of page
if (document.body.classList.contains('errors')) {
  window.scrollTo(0, 0)
}

// point this to any block elt with input elt inside and widget with pebbles
// will be made. Optional blacklist with words that will not be added on enter.
// Optional callback if you wanna do sth with word before adding it as pebble.
// options: dupsAllowed
function pebbleWidget (parent, blacklist, callback, opts) {
  function mkPebbleElt (Name) {
    const div = newElt('div')
    div.style = 'background:#00bcd4;padding-left:10px;padding-right:5px;padding-top:4px;padding-bottom:4px;border:1px solid #00a5bb'
    cladd(div, 'Pebble_ br5- ib- p1- fsxs- fw400- mr2- mb2- cwhi-'.split(' '))
    const bu = newElt('button')
    bu.style = 'border-left: 1px solid #008fa1; padding-left: 5px; margin-left: 4px; line-height: 1; opacity: 0.75;'
    cladd(bu, 'CloseBu_')
    bu.innerHTML = 'x'
    onclick(bu, e => {
      div.remove()
      upd()
    })
    div.innerHTML = Name
    div.appendChild(bu)
    return div
  }

  let cbr = false // callback running
  blacklist.filter(n => n) // no nils in blacklist
  const dupsAllowed = opts?.dupsAllowed

  const inputElt = parent.fc('pebbles')
  cladd(inputElt, 'hid-')

  const inner = newElt('div')
  cladd(inner, 'Inner_ ib- pl2- pt2- bggra2- b- bgra3- w100%-'.split(' '))
  const pebblesList = newElt('div')
  cladd(pebblesList, 'Pebbles_ inline-'.split(' '))
  inner.appendChild(pebblesList)
  const inp = newElt('input')
  cladd(inp, 'Input_ w32- outn- bggra2-'.split(' '))
  inp.type = 'text'
  inner.appendChild(inp)
  parent.appendChild(inner)
  if (isStr(inputElt.value)) {
    for (const Name of inputElt.value.split(',')) {
      const n = mkPebbleElt(Name)
      pebblesList.appendChild(n)
    }
  }
  function upd () {
    console.log('==> upd')
    const l = pebblesList.byClass('Pebble_')
    const a = Array.from(l)
    inputElt.value = a.map(x => x.firstChild.nodeValue).join(',')
  }
  function addPebble (value) {
    cbr = false
    const n = mkPebbleElt(value)
    pebblesList.appendChild(n)
    inp.value = ''
    const l = pebblesList.byClass('Pebble_')
    const a = Array.from(l)
    inputElt.value = a.map(x => x.firstChild.nodeValue).join(',')
    console.log(' add')
  }
  function dontAddPebble () {
    cbr = false
    inp.value = ''
    console.log(' dontadd')
  }
  addListener(inp, 'keydown', ev => {
    switch (ev.key) {
      case 'Enter':
        ev.preventDefault()
        if (blacklist.includes(inp.value)) {
          console.log('blacklisted value ', inp.value)
          inp.value = ''
        } else if (!dupsAllowed && inputElt.value.split(',').includes(inp.value)) {
          console.log('duplicated value ', inp.value)
          inp.value = ''
        } else if (inp.value) {
          if (cbr) return
          if (callback) {
            cbr = true
            callback(inp.value, addPebble, dontAddPebble)
          } else {
            addPebble(inp.value)
          }
        }
        break
      default:
    }
  })
  Sortable.create(parent.fc('Pebbles_'), { onSort: upd })
}

pebbleWidget(fc('Al_'), [thing()], (inpVal, addPebble, dontAddPebble) => {
  let done = false
  const u = urls['*U_SOFT'] + '/' + inpVal
  const onErr = e => {
    console.log(' error, thing doesnt exist')
    dontAddPebble()
    MicroModal.close('Gear.')
    done = true
  }
  const onSucc = e => {
    if (e.getResponseHeader('pagetype') !== 'Thing') {
      onErr()
    } else {
      MicroModal.close('Gear.')
      addPebble(inpVal)
      done = true
    }
  }

  setTimeout(function () {
    // if (!id('Gear.')?.classList.contains('is-open'))
    if (!done) { MicroModal.show('Gear.') }
  }, 150)

  $.get(u, onSucc, onErr)
}
)
