/* IMPACT brand kit site: light switch, phone menu, copy buttons, zip downloads, file finder.
   No libraries and no outside requests. */
(function () {
  'use strict';
  var root = document.documentElement;
  var $ = function (s, el) { return (el || document).querySelector(s); };
  var $$ = function (s, el) { return Array.prototype.slice.call((el || document).querySelectorAll(s)); };

  var toast = $('.toast'), timer;
  function say(text, stay) {
    clearTimeout(timer);
    toast.textContent = text;
    toast.classList.add('on');
    if (!stay) timer = setTimeout(function () { toast.classList.remove('on'); }, 2600);
  }

  /* Dark by default. Light only when the visitor asks, and the choice is kept. */
  var themeBtn = $('.theme');
  function paintTheme() {
    var light = root.dataset.theme === 'light';
    themeBtn.textContent = light ? 'Dark' : 'Light';
    themeBtn.setAttribute('aria-label', light ? 'Switch to the dark look' : 'Switch to the light look');
  }
  themeBtn.hidden = false;
  paintTheme();
  themeBtn.addEventListener('click', function () {
    if (root.dataset.theme === 'light') delete root.dataset.theme; else root.dataset.theme = 'light';
    try { localStorage.setItem('impact-theme', root.dataset.theme || 'dark'); } catch (e) { /* storage blocked */ }
    paintTheme();
  });

  /* Phone menu */
  var burger = $('.burger'), nav = $('.top__nav');
  function menu(open) {
    nav.classList.toggle('open', open);
    burger.setAttribute('aria-expanded', String(open));
    burger.setAttribute('aria-label', open ? 'Close menu' : 'Open menu');
  }
  burger.addEventListener('click', function () { menu(!nav.classList.contains('open')); });
  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape' && nav.classList.contains('open')) { menu(false); burger.focus(); }
  });
  document.addEventListener('click', function (e) { if (!e.target.closest('.top')) menu(false); });
  nav.addEventListener('click', function (e) { if (e.target.closest('a')) menu(false); });

  var tab = $('.tabs [aria-current]');
  if (tab) { var strip = tab.closest('ul'); strip.scrollLeft = tab.offsetLeft - strip.offsetLeft - 40; }

  /* Copy buttons */
  function copyText(text) {
    if (navigator.clipboard && window.isSecureContext) return navigator.clipboard.writeText(text);
    var t = document.createElement('textarea');
    t.value = text; t.style.position = 'fixed'; t.style.opacity = '0';
    document.body.appendChild(t); t.select();
    var ok = document.execCommand('copy'); t.remove();
    return ok ? Promise.resolve() : Promise.reject();
  }
  $$('[data-copy]').forEach(function (b) {
    b.addEventListener('click', function () {
      var from = b.dataset.copy === '#code' ? $('code', b.parentNode).textContent : b.dataset.copy;
      copyText(from).then(
        function () { say(b.dataset.said || (b.dataset.copy === '#code' ? 'Code copied' : 'Copied ' + from)); },
        function () { say('Copying is blocked in this browser. Select the text and copy it.'); });
    });
  });

  /* Zip downloads, made in the browser from the files on this site. Stored, not compressed. */
  var table = [];
  for (var n = 0; n < 256; n++) { var c = n; for (var k = 0; k < 8; k++) c = c & 1 ? 0xEDB88320 ^ (c >>> 1) : c >>> 1; table[n] = c >>> 0; }
  function crc(bytes) {
    var v = 0xFFFFFFFF;
    for (var i = 0; i < bytes.length; i++) v = table[(v ^ bytes[i]) & 255] ^ (v >>> 8);
    return (v ^ 0xFFFFFFFF) >>> 0;
  }
  function pack(entries) {
    var parts = [], central = [], at = 0, enc = new TextEncoder(), d = new Date();
    var time = d.getHours() << 11 | d.getMinutes() << 5 | d.getSeconds() >> 1;
    var date = (d.getFullYear() - 1980) << 9 | (d.getMonth() + 1) << 5 | d.getDate();
    entries.forEach(function (e) {
      var name = enc.encode(e.name), sum = crc(e.data), size = e.data.length;
      function head(sig, dir) {
        var v = new DataView(new ArrayBuffer(dir ? 46 : 30)), p = 0;
        var w2 = function (x) { v.setUint16(p, x, true); p += 2; }, w4 = function (x) { v.setUint32(p, x, true); p += 4; };
        w4(sig); if (dir) w2(20); w2(20); w2(0x0800); w2(0); w2(time); w2(date); w4(sum); w4(size); w4(size); w2(name.length); w2(0);
        if (dir) { w2(0); w2(0); w2(0); w4(0); w4(at); }
        return new Uint8Array(v.buffer);
      }
      central.push(head(0x02014B50, true), name);
      parts.push(head(0x04034B50, false), name, e.data);
      at += 30 + name.length + size;
    });
    var len = central.reduce(function (s, a) { return s + a.length; }, 0);
    var end = new DataView(new ArrayBuffer(22));
    end.setUint32(0, 0x06054B50, true);
    end.setUint16(8, entries.length, true); end.setUint16(10, entries.length, true);
    end.setUint32(12, len, true); end.setUint32(16, at, true);
    return new Blob(parts.concat(central, [new Uint8Array(end.buffer)]), { type: 'application/zip' });
  }
  function encodePath(p) { return p.split('/').map(encodeURIComponent).join('/'); }
  /* Browsers do not let a page read its neighbors when it is opened straight from a folder. */
  if (location.protocol !== 'file:') $$('[data-zip]').forEach(function (b) {
    b.hidden = false;
    b.addEventListener('click', function () {
      if (b.getAttribute('aria-busy') === 'true') return;
      var kit = window.KIT_FILES, want = b.dataset.match ? new RegExp(b.dataset.match) : null;
      var list = kit.files.filter(function (f) { return !want || want.test(f); });
      var out = new Array(list.length), next = 0, done = 0;
      b.setAttribute('aria-busy', 'true');
      function work() {
        if (next >= list.length) return Promise.resolve();
        var i = next++;
        return fetch(b.dataset.base + encodePath(kit.folder + '/' + list[i])).then(function (r) {
          if (!r.ok) throw new Error(list[i]);
          return r.arrayBuffer();
        }).then(function (buf) {
          out[i] = { name: kit.folder + '/' + list[i], data: new Uint8Array(buf) };
          say('Preparing the zip: ' + (++done) + ' of ' + list.length + ' files', true);
          return work();
        });
      }
      Promise.all([work(), work(), work(), work(), work(), work()]).then(function () {
        var a = document.createElement('a'), url = URL.createObjectURL(pack(out));
        a.href = url; a.download = b.dataset.zip; document.body.appendChild(a); a.click(); a.remove();
        setTimeout(function () { URL.revokeObjectURL(url); }, 60000);
        say('Downloaded ' + b.dataset.zip);
      }).catch(function () {
        say('The zip could not be made. Check the connection and try again, or download the files one by one.');
      }).then(function () { b.removeAttribute('aria-busy'); });
    });
  });

  /* File finder on the home page */
  var finder = $('.finder');
  if (finder && window.FINDER) {
    finder.hidden = false;
    var show = function () {
      var v = function (name) { return $('input[name="' + name + '"]:checked', finder).value; };
      var hit = window.FINDER[[v('brand'), v('space'), v('ground'), v('use')].join('|')];
      var stage = $('.ground', finder), img = $('img', stage), link = $('.btn', finder);
      finder.querySelector('.finder__out').dataset.brand = v('brand');
      stage.className = 'ground ' + hit.look + (/light/.test(v('ground')) ? ' light' : '');
      img.src = hit.show; img.alt = hit.alt;
      $('b', finder).textContent = hit.name;
      $('.finder__file p', finder).textContent = hit.note;
      link.href = hit.file;
    };
    finder.addEventListener('change', show);
    show();
  }
})();
