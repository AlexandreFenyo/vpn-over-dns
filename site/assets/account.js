// Top right of every page: "Sign in / Create account", or the name of the signed-in user and a link to the account.
// The box stays hidden until its content is known (no flash of the wrong links): the last known state, kept in this
// browser, is shown at once, then /account/me confirms it (the box is shown anyway after 1.5 s).
(function () {
  var KEY = "vod-account";
  var root = document.documentElement;
  root.classList.add("acct-pending");
  var shown = false;

  function cached() {
    try { return JSON.parse(localStorage.getItem(KEY) || "null"); } catch (e) { return null; }
  }
  function remember(me) {
    try { localStorage.setItem(KEY, JSON.stringify(me)); } catch (e) {}
  }
  function render(me) {
    var box = document.getElementById("account");
    if (!box) return;
    if (me && me.signedIn) {
      if (!box.dataset.signedIn || box.dataset.name !== me.name) {
        box.textContent = "";
        var a = document.createElement("a");
        a.href = "/account/";
        a.className = "signup";
        a.textContent = (me.name || "My account") + " · My account";
        box.appendChild(a);
        box.dataset.signedIn = "1";
        box.dataset.name = me.name || "";
      }
    } else if (box.dataset.signedIn) {
      box.innerHTML = '<a href="/account/login">Sign in</a><a href="/account/login?mode=signup" class="signup">Create account</a>';
      delete box.dataset.signedIn;
    }
  }
  function show() {
    if (shown) return;
    shown = true;
    root.classList.remove("acct-pending");
  }

  var last = cached();
  document.addEventListener("DOMContentLoaded", function () {
    if (last) { render(last); show(); }
    setTimeout(show, 1500);
    if (!window.fetch) { show(); return; }
    fetch("/account/me", { credentials: "same-origin", cache: "no-store" })
      .then(function (r) { return r.ok ? r.json() : null; })
      .then(function (me) {
        if (me) { remember({ signedIn: !!me.signedIn, name: me.name || "" }); render(me); }
        show();
      })
      .catch(show);
  });
})();
