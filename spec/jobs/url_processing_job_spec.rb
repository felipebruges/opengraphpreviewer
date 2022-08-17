require 'rails_helper'

RSpec.describe UrlProcessingJob, type: :job do
  ActiveJob::Base.queue_adapter = :test

  describe 'perform', vcr: true do
    let(:processing) { create(:url_processing, input_url: 'https://ogp.me/') }

    it 'enqueues a job' do
      expect { UrlProcessingJob.perform_later(processing.id) }.to have_enqueued_job
    end

    it 'saves the image to the processing record after performing' do
      UrlProcessingJob.perform_now(processing.id)

      expect(processing.reload.og_image_url).not_to be_nil
    end
  end
end
