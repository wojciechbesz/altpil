/* global Lightbox */

function initMaiBut () {
  onclick(id('maiBut'), e => {
    cltog(fc('ThMoInf_'), 'hid-')
    if (e.target.innerText === e.target.dataset.a) {
      e.target.innerText = e.target.dataset.b
    } else {
      e.target.innerText = e.target.dataset.a
    }
  })
}
initMaiBut()

function initCogMenu () {
  let i = -1
  function item (index) {
    return id('Cogmenu').children.item(index).firstChild
  }
  function focusItem (index) {
    const it = item(index)
    cladd(it, 'bgtea4-')
    attset(it, 'aria-selected', 'true')
  }
  function unfocusAllItems () {
    for (const l of qsa('#Cogmenu a')) {
      cldel(l, 'bgtea4-')
      attdel(l, 'aria-selected')
    }
  }
  // based on wai-aria-practices/examples/menu-button
  addListener(fc('Cog_'), 'keydown', e => {
    const m = id('Cogmenu')
    switch (e.key) {
      case 'Enter':
      case 'Down': // IE/Edge specific value
      case 'ArrowDown':
        // prevent Enter from sending 'click' event
        e.preventDefault()
        if (!(isVisible(m))) {
          cldel(m, 'hid-')
          i = 0
          focusItem(i)
        } else {
          // MENU ALREADY VISIBLE
          if (e.key === 'ArrowDown') {
            unfocusAllItems()
            i === 2 ? i = 0 : i = i + 1
            focusItem(i)
          } else if (e.key === 'Enter') {
            item(i).click()
          }
        }
        break
      case 'ArrowUp':
        if (isVisible(m)) {
          unfocusAllItems()
          i <= 0 ? i = 2 : i = i - 1
          focusItem(i)
        }
        break
    }
  })
  onclick(fc('Cog_'), e => {
    cltog(id('Cogmenu'), 'hid-')
    i = -1
  })
  function hideAndReset () {
    cladd(id('Cogmenu'), 'hid-')
    unfocusAllItems()
    i = 0
  }
  runFnOnEsc(hideAndReset)
  addListener(fc('Cog_'), 'blur', ev => {
    hideAndReset()
    const rt = ev.relatedTarget
    if (get(rt, 'nodeName') === 'A' &&
      get(rt, 'parentNode.parentNode.id') === 'Cogmenu') {
      ev.relatedTarget.click()
    }
  })
}
initCogMenu()

// jsOnlyLightbox.js
function initLightBox () {
  const lightbox = new Lightbox()
  lightbox.load({ maxImgSize: 0.95, loadingAnimation: 50, animation: 50 })
  const closeBu = qs('.jslghtbx-close')
  if (closeBu) closeBu.innerText = ''
}
initLightBox()

addListener(fc('DesAndAlts_'), 'htmx:afterSettle', x => {
  initMaiBut()
  initCogMenu()
  initLightBox()
  initTabs()
})
