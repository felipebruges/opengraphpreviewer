class UrlProcessor
  require 'open-uri'

  def initialize(processing_id)
    @processing = UrlProcessing.find(processing_id)
  end

  def process
    return not_pending_error unless @processing.pending?

    @processing.in_progress!

    fetch_html_document
    find_og_image_url
    save_image_and_finish!
  rescue SocketError
    @processing.failure!
    socket_error
  rescue Errno::ECONNREFUSED
    @processing.failure!
    connection_error
  end

  private

  def fetch_html_document
    @document = Nokogiri::HTML(URI.parse(@processing.input_url).open)
  end

  def find_og_image_url
    @og_image_url = @document.xpath("//meta[@property='og:image']/@content").to_s
  end

  def save_image_and_finish!
    UrlProcessing.transaction do
      if @og_image_url.present?
        @processing.update!(og_image_url: @og_image_url, status: 'success')
        'success'
      else
        @processing.failure!
        image_error
      end
    end
  end

  def not_pending_error
    "Could not process URL (ID: #{@processing.id}). UrlProcessing status is different from pending."
  end

  def socket_error
    "Could not process URL (ID: #{@processing.id}). Failed to open TCP connection (SocketError)."
  end

  def connection_error
    "Could not process URL (ID: #{@processing.id}). Failed to open TCP connection (ECONNREFUSED)."
  end

  def image_error
    "Could not find image from URL (ID: #{@processing.id})."
  end
end
