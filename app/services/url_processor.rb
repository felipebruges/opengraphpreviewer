class UrlProcessor
  require 'open-uri'

  def initialize(processing_id)
    @processing = UrlProcessing.find(processing_id)
  end

  def process
    return false unless @processing.pending?

    @processing.in_progress!

    fetch_html_document
    return false if @document.blank?

    fetch_og_image_url

    UrlProcessing.transaction do
      if @og_image_url.present?
        @processing.update(og_image_url: @og_image_url, status: 'success')
      else
        @processing.failure!
      end
    end
  end

  private

  def fetch_html_document
    @document = Nokogiri::HTML(URI.open(@processing.input_url))
  rescue SocketError, Errno::ENOENT => e
    @processing.failure!
  end

  def fetch_og_image_url
    @og_image_url = @document.xpath("//meta[@property='og:image']/@content").to_s
  end
end
