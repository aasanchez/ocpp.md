// Draw Mermaid diagrams only when they come near the screen. The large
// pages hold hundreds of diagrams; drawing them all at load is too slow.
// The Mermaid library itself loads only when the first diagram is near.
(function () {
  "use strict";

  var script = document.currentScript;
  var mermaidUrl = script.src.replace(/diagrams\.js(\?.*)?$/, "mermaid.min.js");

  var nodes = [];

  document.querySelectorAll("pre.mermaid").forEach(function (pre) {
    var div = document.createElement("div");
    div.className = "mermaid";
    div.textContent = pre.textContent;
    div.title = "Click to switch between fit and full size";
    div.tabIndex = 0;
    div.addEventListener("click", function () {
      toggleSize(div);
    });
    div.addEventListener("keydown", function (event) {
      if (event.key === "Enter" || event.key === " ") {
        event.preventDefault();
        toggleSize(div);
      }
    });
    pre.replaceWith(div);
    nodes.push(div);
  });

  // A table wider than the column scrolls. Make it reachable with the
  // keyboard so it can be scrolled without a mouse.
  if ("IntersectionObserver" in window) {
    var tables = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          tables.unobserve(entry.target);
          if (entry.target.scrollWidth > entry.target.clientWidth) {
            entry.target.tabIndex = 0;
          }
        }
      });
    });
    document.querySelectorAll("main table").forEach(function (table) {
      tables.observe(table);
    });
  }

  if (nodes.length === 0) {
    return;
  }

  // The figure caption is the block quote right after the diagram.
  function caption(node) {
    var next = node.nextElementSibling;
    if (next && next.tagName === "BLOCKQUOTE" && /^\s*Figure\b/.test(next.textContent)) {
      return next.textContent.trim();
    }
    return "Diagram";
  }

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

  var ready = null;

  function loadMermaid() {
    if (!ready) {
      ready = new Promise(function (resolve, reject) {
        var tag = document.createElement("script");
        tag.src = mermaidUrl;
        tag.onload = function () {
          window.mermaid.initialize({
            startOnLoad: false,
            theme: "neutral",
            fontFamily: "\"Courier New\", Courier, monospace",
            securityLevel: "strict"
          });
          resolve();
        };
        tag.onerror = reject;
        document.head.appendChild(tag);
      });
    }
    return ready;
  }

  // Mermaid cannot draw two diagrams at the same time, so draw one by one.
  var queue = Promise.resolve();

  function draw(node) {
    queue = queue.then(loadMermaid).then(function () {
      return window.mermaid.run({ nodes: [node], suppressErrors: true });
    }).then(function () {
      var svg = node.querySelector("svg");
      if (svg) {
        svg.setAttribute("role", "img");
        svg.setAttribute("aria-label", caption(node));
      }
    }).catch(function () {
      // Leave the diagram source text in place.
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
