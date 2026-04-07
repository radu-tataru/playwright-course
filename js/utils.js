/* utils.js — Copy-to-clipboard on all pre blocks */
/* Injects a Copy button into every <pre> element. Clicking it copies
   the contained code text to the clipboard with visual feedback. */

document.addEventListener('DOMContentLoaded', function () {
  var blocks = document.querySelectorAll('pre');

  blocks.forEach(function (pre) {
    var btn = document.createElement('button');
    btn.type = 'button';
    btn.className = 'copy-btn';
    btn.textContent = 'Copy';
    pre.appendChild(btn);

    btn.addEventListener('click', function () {
      var code = pre.querySelector('code');
      var text = code ? code.textContent : pre.textContent;

      navigator.clipboard.writeText(text).then(function () {
        btn.textContent = 'Copied!';
        setTimeout(function () { btn.textContent = 'Copy'; }, 2000);
      }).catch(function () {
        btn.textContent = 'Error';
        setTimeout(function () { btn.textContent = 'Copy'; }, 2000);
      });
    });
  });
});
