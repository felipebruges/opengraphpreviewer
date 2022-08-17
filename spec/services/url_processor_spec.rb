require 'rails_helper'

RSpec.describe 'UrlProcessor' do
  describe 'process' do
    let(:processing) { create(:url_processing) }

    subject { UrlProcessor.new(processing.id).process }

    context 'when status is not PENDING' do
      context 'when IN_PROGRESS' do
        before { processing.in_progress! }

        it 'does not process anything and returns error' do
          expect(subject).to include('UrlProcessing status is different from pending')
          expect(subject).to include("ID: #{processing.id}")
        end
      end

      context 'when SUCCESS' do
        before { processing.success! }

        it 'does not process anything and returns error' do
          expect(subject).to include('UrlProcessing status is different from pending')
          expect(subject).to include("ID: #{processing.id}")
        end
      end

      context 'when FAILURE' do
        before { processing.failure! }

        it 'does not process anything and returns error' do
          expect(subject).to include('UrlProcessing status is different from pending')
          expect(subject).to include("ID: #{processing.id}")
        end
      end
    end

    context 'when status is PENDING', vcr: true do
      context 'with a valid but non-existing URL' do
        let(:processing) { create(:url_processing, input_url: 'https://www.thispagedoesnotexists.com/') }

        it 'returns error' do
          expect(subject).to include("ID: #{processing.id}")
          expect(processing.reload.og_image_url).to be_nil
        end
      end

      context 'with a malformed URL' do
        let(:processing) { create(:url_processing, input_url: 'http:/malformed.url') }

        it 'returns error' do
          expect(subject).to include("ID: #{processing.id}")
          expect(processing.reload.og_image_url).to be_nil
        end
      end

      context 'with something not recognized as a URL' do
        let(:processing) { create(:url_processing, input_url: 'random') }

        it 'returns error' do
          expect(subject).to include("ID: #{processing.id}")
          expect(processing.reload.og_image_url).to be_nil
        end
      end

      context 'without image result' do
        let(:processing) { create(:url_processing) }

        it 'returns error' do
          expect(subject).to include('Could not find image from URL')
          expect(subject).to include("ID: #{processing.id}")
          expect(processing.reload.og_image_url).to be_nil
        end
      end

      context 'with a successful image result' do
        let(:processing) { create(:url_processing, input_url: 'https://ogp.me/') }

        it "returns 'success' and image URL is saved" do
          expect(subject).to eq('success')
          expect(processing.reload.og_image_url).not_to be_nil
        end
      end
    end
  end
end
