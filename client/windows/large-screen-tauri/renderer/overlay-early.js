(function () {
  try {
    if (/[?&]overlay=1/.test(location.search)) document.documentElement.classList.add("overlay-preload");
  } catch (e) {}
})();
