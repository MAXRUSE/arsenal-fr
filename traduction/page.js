// Arsenal (version française) : traduit les textes affichés par une page, sans toucher à ses données.
// Un texte absent du dictionnaire reste en anglais.
(function () {
  var D = __DICTIONNAIRE__
  var MOIS = { jan: 'janvier', feb: 'février', mar: 'mars', apr: 'avril', may: 'mai', jun: 'juin', jul: 'juillet', aug: 'août', sep: 'septembre', oct: 'octobre', nov: 'novembre', dec: 'décembre' }
  var RE_MOIS = /\b(January|February|March|April|June|July|August|September|October|November|December|Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)\b(?=,| \d|$)/g
  var RE_NOMBRE = /\d+(?:[.,:]\d+)*/g
  var SAUTER = { SCRIPT: 1, STYLE: 1, NOSCRIPT: 1, CODE: 1, PRE: 1, TEXTAREA: 1 }
  var ATTRS = ['title', 'aria-label', 'placeholder']

  // « event[s] » dans une clé vaut pour « event » et « events ».
  var T = Object.create(null)
  Object.keys(D).forEach(function (k) {
    if (k.indexOf('[s]') < 0) { T[k] = D[k]; return }
    T[k.replace('[s]', '')] = D[k].replace('[s]', '')
    T[k.replace('[s]', 's')] = D[k].replace('[s]', 's')
  })

  function heure24(_, h, m, s, ap) {
    var n = (Number(h) % 12) + (/p/i.test(ap) ? 12 : 0)
    return n + ':' + m + (s || '')
  }

  function traduire(brut) {
    var t = brut.replace(/\s+/g, ' ').trim()
    if (t.length < 2 || !/[a-z]/i.test(t)) return null
    t = t.replace(/(\d{1,2}):(\d\d)(:\d\d)? ?([AP]M)\b/gi, heure24)
    t = t.replace(/\S+[\\/]\.claude[\\/]settings\.json/, '~/.claude/settings.json')
    var mois = null
    var cle = t.replace(RE_MOIS, function (m) { mois = MOIS[m.slice(0, 3).toLowerCase()]; return '%M' })
    var nombres = cle.match(RE_NOMBRE) || []
    cle = cle.replace(RE_NOMBRE, '#')
    var fr = T[cle]
    if (fr === undefined) return null
    var i = 0
    fr = fr.replace(/\{(\d)\}|#/g, function (x, n) { return n ? nombres[n - 1] : (i < nombres.length ? nombres[i++] : x) })
    if (mois) fr = fr.replace('%M', mois)
    return brut.match(/^\s*/)[0] + fr + brut.match(/\s*$/)[0]
  }

  function noeud(n) {
    var p = n.parentElement
    if (!p || SAUTER[p.tagName] || p.isContentEditable) return
    var fr = traduire(n.data)
    if (fr !== null && fr !== n.data) n.data = fr
  }
  function attributs(e) {
    ATTRS.forEach(function (a) {
      var v = e.getAttribute && e.getAttribute(a)
      if (!v) return
      var fr = traduire(v)
      if (fr !== null && fr !== v) e.setAttribute(a, fr)
    })
  }
  function arbre(r) {
    if (r.nodeType === 3) { noeud(r); return }
    if (r.nodeType !== 1) return
    attributs(r)
    r.querySelectorAll('[title],[aria-label],[placeholder]').forEach(attributs)
    var w = document.createTreeWalker(r, 4), n
    while ((n = w.nextNode())) noeud(n)
  }

  function demarrer() {
    document.documentElement.lang = 'fr'
    arbre(document.body)
    new MutationObserver(function (liste) {
      liste.forEach(function (m) {
        if (m.type === 'characterData') noeud(m.target)
        else if (m.type === 'attributes') attributs(m.target)
        else m.addedNodes.forEach(arbre)
      })
    }).observe(document.body, { subtree: true, childList: true, characterData: true, attributes: true, attributeFilter: ATTRS })
  }
  if (document.body) demarrer()
  else document.addEventListener('DOMContentLoaded', demarrer)
})()
