import "bootstrap"
import "controllers"

// update frontend by polling
(function() {
  const processingPreview = document.getElementById('processing-preview');
  const previewContainer = document.getElementById('processing-preview-container');

  if (processingPreview) {
    const processingStatus = processingPreview.dataset.status;
    let intervalId = '';

    // fetch only if jobs are pending or in progress
    if (['pending', 'in_progress'].includes(processingStatus)) {
      intervalId = setInterval(() => {
        fetch(`/url_processings/${processingPreview.dataset.processingId}/preview`)
          .then(response => response.text())
          .then(data => {
            previewContainer.innerHTML = data;
          });
      }, 1000);
    }

    // stop polling after 5 seconds
    setTimeout(function() {
        clearInterval(intervalId);
    }, 5000);
  }
})();
