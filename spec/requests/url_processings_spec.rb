require 'rails_helper'

RSpec.describe 'UrlProcessings', type: :request do
  describe 'GET new' do
    it 'is the homepage and it renders the new UrlProcessings form' do
      get root_path

      expect(response).to render_template(:new)
      expect(response.body).to include('Preview')
    end
  end

  describe 'POST create' do
    let(:params) { { url_processing: { input_url: 'http://www.createprocessing.com/' } } }

    subject { post url_processings_path, params: params }

    it 'creates a new UrlProcessings record' do
      subject

      expect(UrlProcessing.count).to eq 1
      expect(UrlProcessing.last.input_url).to eq('http://www.createprocessing.com/')
    end

    it 'redirects to the show page of the record' do
      subject

      expect(response).to redirect_to(assigns(:url_processing))
      follow_redirect!
      expect(response).to render_template(:show)
      expect(response.body).to include('Trying to retrieve image data...')
    end

    it 'calls UrlProcessingJob with the id of the record' do
      expect { subject }.to have_enqueued_job(UrlProcessingJob).with(UrlProcessing.last)
    end

    context 'when the record is not valid' do
      let(:params) { { url_processing: { input_url: '' } } }

      it 'returns unprocessable entity error' do
        subject

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe 'GET show' do
    let(:processing) { create(:url_processing, :processed) }

    subject { get url_processing_path(processing.id) }

    it 'renders the show page of the record' do
      subject

      expect(response).to render_template(:show)
      expect(response.body).to include('<img class="img-fluid" src="http://www.example.com/image.png" />')
      expect(response.body).to include('data-status="success"')
      expect(response.body).to include(format('data-processing-id="%i"', processing.id))
    end

    context 'with invalid ID' do
      it 'redirects to the new page' do
        get url_processing_path(0)

        expect(response).to redirect_to action: :new
      end
    end
  end

  describe 'GET preview' do
    let(:processing) { create(:url_processing) }

    subject { get preview_url_processing_path(processing.id) }

    it 'renders the preview partial' do
      subject

      expect(response).to render_template(partial: '_preview')
      expect(response.body).to include('data-status="pending"')
      expect(response.body).to include(format('data-processing-id="%i"', processing.id))
    end
  end
end
