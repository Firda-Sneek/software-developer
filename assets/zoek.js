// Statisch zoeken. De index komt uit zoekindex.json, naast deze file in out/.
(function () {
  var field = document.getElementById("zoekveld");
  if (!field || !field.form) return;
  var results = field.form.querySelector(".zoek-resultaten");
  var indexUrl = field.getAttribute("data-index");
  var root = field.getAttribute("data-wortel") || "";
  var items = null;
  var loading = null;

  function load() {
    if (items) return Promise.resolve(items);
    if (loading) return loading;
    loading = fetch(indexUrl)
      .then(function (response) {
        if (!response.ok) throw new Error("index");
        return response.json();
      })
      .then(function (data) {
        items = data.items || [];
        return items;
      });
    return loading;
  }

  function hide() {
    results.hidden = true;
    results.replaceChildren();
  }

  function show(hits) {
    results.replaceChildren();
    if (!hits.length) {
      var empty = document.createElement("li");
      empty.textContent = "Geen resultaten";
      results.appendChild(empty);
      results.hidden = false;
      return;
    }
    hits.slice(0, 12).forEach(function (item) {
      var li = document.createElement("li");
      var link = document.createElement("a");
      link.href = root + item.pad + (item.anker ? "#" + item.anker : "");
      link.textContent = item.titel;
      li.appendChild(link);
      results.appendChild(li);
    });
    results.hidden = false;
  }

  field.form.addEventListener("submit", function (event) {
    event.preventDefault();
  });

  field.addEventListener("input", function () {
    var query = field.value.trim().toLowerCase();
    if (query.length < 2) {
      hide();
      return;
    }
    load()
      .then(function (all) {
        if (field.value.trim().toLowerCase() !== query) return;
        show(
          all.filter(function (item) {
            var title = (item.titel || "").toLowerCase();
            var text = (item.tekst || "").toLowerCase();
            return title.indexOf(query) !== -1 || text.indexOf(query) !== -1;
          }),
        );
      })
      .catch(function () {
        hide();
      });
  });

  field.addEventListener("keydown", function (event) {
    if (event.key === "Escape") hide();
  });

  document.addEventListener("click", function (event) {
    if (!field.form.contains(event.target)) hide();
  });
})();
