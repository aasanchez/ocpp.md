// Draw Mermaid diagrams only when they come near the screen. The large
// pages hold hundreds of diagrams; drawing them all at load is too slow.
(function () {
  "use strict";

  mermaid.initialize({
    startOnLoad: false,
    theme: "neutral",
    fontFamily: "\"Courier New\", Courier, monospace",
    securityLevel: "strict"
  });

  var blocks = document.querySelectorAll("pre.mermaid");
  var nodes = [];

  blocks.forEach(function (pre) {
    var div = document.createElement("div");
    div.className = "mermaid";
    div.textContent = pre.textContent;
    div.title = "Click to switch between fit and full size";
    div.addEventListener("click", function () {
      toggleSize(div);
    });
    pre.replaceWith(div);
    nodes.push(div);
  });

  // A diagram fits the column. A click shows it at full size, with a
  // scroll bar when it is wider than the column; a second click fits it again.
  function toggleSize(node) {
    var svg = node.querySelector("svg");
    if (!svg || !svg.viewBox || !svg.viewBox.baseVal) {
      return;
    }
    if (node.classList.toggle("full")) {
      svg.style.maxWidth = "none";
      svg.setAttribute("width", svg.viewBox.baseVal.width);
    } else {
      svg.style.maxWidth = svg.viewBox.baseVal.width + "px";
      svg.setAttribute("width", "100%");
    }
  }

  // Mermaid cannot draw two diagrams at the same time, so draw one by one.
  var queue = Promise.resolve();

  function draw(node) {
    queue = queue.then(function () {
      return mermaid.run({ nodes: [node], suppressErrors: true });
    });
  }

  if (!("IntersectionObserver" in window)) {
    nodes.forEach(draw);
    return;
  }

  var observer = new IntersectionObserver(function (entries) {
    entries.forEach(function (entry) {
      if (entry.isIntersecting) {
        observer.unobserve(entry.target);
        draw(entry.target);
      }
    });
  }, { rootMargin: "1000px 0px" });

  nodes.forEach(function (node) {
    observer.observe(node);
  });
})();
