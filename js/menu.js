onclick(fc('PlBu_'), e => cltog(fc('PlDr_'), 'hid-'))

;(function () {
  let i = -1 // index
  const count = get(fc('Menu1_'), 'children.length') || 0
  const onCl = ['bgwhi-', 'cbla-']
  const offCl = ['f:ctea1-', 'h:ctea1-']
  function butTog () {
    cltog(fc('Menu1But_'), ...onCl.concat(offCl))
  }
  function m1ButOff () {
    cldel(fc('Menu1But_'), onCl)
    cladd(fc('Menu1But_'), offCl)
  }
  function butOn () {
    cladd(fc('Menu1But_'), onCl)
    cldel(fc('Menu1But_'), offCl)
  }
  function item (index) {
    return fc('Menu1_').children.item(index).firstChild
  }
  function focusItem (index) {
    cladd(item(index), 'bgtea4-')
  }
  function unfocusItems () {
    for (const l of qsa('.Menu1_ > * > *')) {
      cldel(l, 'bgtea4-')
    }
  }
  addListener(fc('Menu1But_'), 'keydown', ev => {
    const m1 = fc('Menu1_')
    switch (ev.key) {
      case 'Enter':
      case 'Down':
      case 'ArrowDown':
        ev.preventDefault()
        if (!(isVisible(m1))) {
          cldel(m1, 'hid-')
          i = 0
          focusItem(i)
          butOn()
        } else {
          // MENU ALREADY VISIBLE
          if (ev.key === 'ArrowDown') {
            unfocusItems()
            i === (count - 1) ? i = 0 : i = i + 1
            focusItem(i)
          } else if (ev.key === 'Enter') {
            item(i).click()
          }
        }
        break
      case 'ArrowUp':
        if (isVisible(m1)) {
          unfocusItems()
          i <= 0 ? i = count - 1 : i = i - 1
          focusItem(i)
        }
        break
    }
  })
  onclick(fc('Menu1But_'), e => {
    cltog(fc('Menu1_'), 'hid-')
    butTog()
    i = -1
  })
  function m1close () {
    cladd(fc('Menu1_'), 'hid-')
    unfocusItems()
    i = 0
    m1ButOff(0)
  }
  addListener(fc('Menu1But_'), 'blur', ev => {
    m1close()
    const x = get(ev, 'relatedTarget.parentNode.parentNode')
    if (get(x, 'nodeName') === 'UL' &&
         run(get(x, 'classList'), 'contains', ['Menu1_'])) {
      ev.relatedTarget.click()
    }
  })
  runFnOnEsc(m1close)
})()

addListener(id('menubar-login'), 'keydown', e => {
  switch (e.key) {
    // SpaceBar
    case ' ':
      e.target.click()
      // prevent default down scroll (browsers do that on pressing SpaceBar)
      e.preventDefault()
      break
  }
})
