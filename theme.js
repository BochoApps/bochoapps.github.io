// Light/dark switch (home and app pages; other pages just apply the saved choice). Without a choice the page follows the device setting; a click saves the
// visitor's choice in this browser only. Loaded in <head> (not deferred) so a saved theme applies before the first paint.
(function () {
  var key = "bochoapps-theme"
  var root = document.documentElement
  try {
    var saved = localStorage.getItem(key)
    if (saved === "light" || saved === "dark") root.setAttribute("data-theme", saved)
  } catch (e) {}
  var system = window.matchMedia ? matchMedia("(prefers-color-scheme: dark)") : null
  function current() {
    return root.getAttribute("data-theme") || (system && system.matches ? "dark" : "light")
  }
  document.addEventListener("DOMContentLoaded", function () {
    var button = document.getElementById("theme-toggle")
    if (!button) return
    function label() {
      var dark = current() === "dark"
      var text = dark ? button.getAttribute("data-to-light") : button.getAttribute("data-to-dark")
      button.setAttribute("aria-label", text)
      button.setAttribute("title", text)
    }
    label()
    button.addEventListener("click", function () {
      var next = current() === "dark" ? "light" : "dark"
      root.setAttribute("data-theme", next)
      try { localStorage.setItem(key, next) } catch (e) {}
      label()
    })
    if (system && system.addEventListener) system.addEventListener("change", label)
  })
})()
