class UrlProcessingJob < ApplicationJob
  queue_as :default

  def perform(url_processing_id)
    # UrlProcessings#UPDATE >>> in_progress

    if UrlProcessor.new(url_processing_id).process
      # UrlProcessings#UPDATE >>> success
    else
      # UrlProcessings#UPDATE >>> failure
    end
  end
end
