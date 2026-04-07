/* nav.js — Sidebar active-state highlighting */
/* Reads the current page URL and marks the matching sidebar link with
   aria-current="page" and class="active" for CSS styling. */

document.addEventListener('DOMContentLoaded', function () {
  var currentPath = window.location.pathname;
  var links = document.querySelectorAll('.sidebar nav a');

  links.forEach(function (link) {
    var linkUrl = new URL(link.href, window.location.origin);
    var linkPath = linkUrl.pathname;

    // Normalize: remove trailing slash for comparison
    var normalizedCurrent = currentPath.replace(/\/index\.html$/, '/').replace(/\/$/, '');
    var normalizedLink = linkPath.replace(/\/index\.html$/, '/').replace(/\/$/, '');

    if (normalizedCurrent === normalizedLink ||
        currentPath.endsWith(linkPath.split('/').pop())) {
      link.setAttribute('aria-current', 'page');
      link.classList.add('active');
    }
  });
});
