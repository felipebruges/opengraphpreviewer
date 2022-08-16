require 'rails_helper'

RSpec.describe UrlProcessing, type: :model do
  it { should define_enum_for(:status).with_values([:pending, :in_progress, :success, :failure]) }

  describe 'validations' do
    it { is_expected.to validate_presence_of(:input_url) }
  end

  describe 'status' do
    context 'default' do
      let(:processing) { create(:url_processing) }

      it 'has PENDING as default status' do
        expect(processing.pending?).to be true
      end

      it 'has a status message' do
        expect(processing.status_message).to eq('Trying to retrieve image data...')
      end
    end

    context 'when IN_PROGRESS' do
      let(:processing) { create(:url_processing, status: 'in_progress') }

      it 'has a status message' do
        expect(processing.status_message).to eq('Started background process...')
      end
    end

    context 'when SUCCESS' do
      let(:processing) { create(:url_processing, status: 'success') }

      it 'has no status message' do
        expect(processing.status_message).to be_nil
      end
    end

    context 'when FAILURE' do
      let(:processing) { create(:url_processing, status: 'failure') }

      it 'has a status message' do
        expect(processing.status_message).to eq('Failed to retrieve image data.')
      end
    end
  end
end
