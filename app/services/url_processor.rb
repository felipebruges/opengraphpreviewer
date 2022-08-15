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

    save_image_and_finish
  end

  private

  def fetch_html_document
    @document = Nokogiri::HTML(URI.parse(@processing.input_url).open)
  rescue SocketError, Errno::ENOENT
    @processing.failure!
  end

  def fetch_og_image_url
    @og_image_url = @document.xpath("//meta[@property='og:image']/@content").to_s
  end

  def save_image_and_finish
    UrlProcessing.transaction do
      if @og_image_url.present?
        @processing.update(og_image_url: @og_image_url, status: 'success')
      else
        @processing.failure!
      end
    end
  end
end
