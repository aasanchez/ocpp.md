// The banner that says this is an unofficial site. "I understand" hides
// it for 24 hours. This runs in <head> so a hidden banner never flashes.
// The only stored value is the time of the click, in this browser.
(function () {
  "use strict";

  var key = "ocpp-notice-dismissed-at";
  var day = 24 * 60 * 60 * 1000;
  var root = document.documentElement;

  function read() {
    try {
      return Number(window.localStorage.getItem(key)) || 0;
    } catch (e) {
      return 0;
    }
  }

  root.classList.add("js");
  if (Date.now() - read() < day) {
    root.classList.add("notice-hidden");
  }

  document.addEventListener("DOMContentLoaded", function () {
    var notice = document.getElementById("notice");
    var button = document.getElementById("notice-ok");
    if (!notice || !button) {
      return;
    }

    // Reserve the banner's real height at the end of the page.
    function reserve() {
      root.style.setProperty("--notice-height", notice.offsetHeight + "px");
    }
    reserve();
    window.addEventListener("resize", reserve);

    button.addEventListener("click", function () {
      try {
        window.localStorage.setItem(key, String(Date.now()));
      } catch (e) {
        // Storage is off: hide the banner for this page only.
      }
      root.classList.add("notice-hidden");
    });
  });
})();
