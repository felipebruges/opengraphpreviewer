class UrlProcessingsController < ApplicationController
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  before_action :load_processing, only: %i[show preview]

  def new
    @url_processing = UrlProcessing.new
  end

  def create
    @url_processing = UrlProcessing.new(url_processing_params)

    if @url_processing.save
      UrlProcessingJob.perform_later(@url_processing.id)

      redirect_to @url_processing
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show; end

  def preview
    render partial: 'preview'
  end

  private

  def load_processing
    @url_processing = UrlProcessing.find(params[:id])
  end

  def url_processing_params
    params.require(:url_processing).permit(:input_url)
  end

  def record_not_found
    redirect_to action: :new
  end
end
