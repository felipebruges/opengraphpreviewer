class UrlProcessingJob < ApplicationJob
  queue_as :default

  def perform(url_processing_id)
    if UrlProcessor.new(url_processing_id).process
      puts "UrlProcessor service successful. ID: #{url_processing_id}."
    else
      puts "UrlProcessor service failed to process URL. ID: #{url_processing_id}."
    end
  end
end
