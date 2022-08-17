class UrlProcessingJob < ApplicationJob
  queue_as :default

  def perform(url_processing_id)
    result = UrlProcessor.new(url_processing_id).process

    return if result == 'success'

    Rails.logger.debug do
      result
    end
  end
end
