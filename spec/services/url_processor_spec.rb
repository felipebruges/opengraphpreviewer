require 'rails_helper'

RSpec.describe 'UrlProcessor' do
  describe 'process' do
    let(:processing) { create(:url_processing) }

    context 'when status is not PENDING' do
      context 'when IN_PROGRESS' do
        before { processing.in_progress! }

        it 'does not process anything and returns error' do
          expect(UrlProcessor.new(processing.id).process).to include('UrlProcessing status is different from pending')
          expect(UrlProcessor.new(processing.id).process).to include("ID: #{processing.id}")
        end
      end

      context 'when SUCCESS' do
        before { processing.success! }

        it 'does not process anything and returns error' do
          expect(UrlProcessor.new(processing.id).process).to include('UrlProcessing status is different from pending')
          expect(UrlProcessor.new(processing.id).process).to include("ID: #{processing.id}")
        end
      end

      context 'when FAILURE' do
        before { processing.failure! }

        it 'does not process anything and returns error' do
          expect(UrlProcessor.new(processing.id).process).to include('UrlProcessing status is different from pending')
          expect(UrlProcessor.new(processing.id).process).to include("ID: #{processing.id}")
        end
      end
    end

    context 'when status is PENDING' do
      context 'with a valid but non-existing URL' do
        let(:processing) { create(:url_processing, input_url: 'https://www.thispagedoesnotexists.com/') }

        it 'returns socket error' do
          expect(UrlProcessor.new(processing.id).process).to include('SocketError')
          expect(UrlProcessor.new(processing.id).process).to include("ID: #{processing.id}")
        end
      end

      context 'with a malformed URL' do
        let(:processing) { create(:url_processing, input_url: 'http:/malformed.url') }

        it 'returns connection refused error' do
          expect(UrlProcessor.new(processing.id).process).to include('ECONNREFUSED')
          expect(UrlProcessor.new(processing.id).process).to include("ID: #{processing.id}")
        end
      end

      context 'without image result' do
        let(:processing) { create(:url_processing) }

        it 'returns connection refused error' do
          expect(UrlProcessor.new(processing.id).process).to include('Could not find image from URL')
          expect(UrlProcessor.new(processing.id).process).to include("ID: #{processing.id}")
        end
      end

      context 'with a successful image result' do
        let(:processing) { create(:url_processing, input_url: 'https://ogp.me/') }

        it "returns 'success' and image URL is saved" do
          expect(UrlProcessor.new(processing.id).process).to eq('success')
          expect(processing.reload.og_image_url).not_to be_nil
        end
      end
    end
  end
end
