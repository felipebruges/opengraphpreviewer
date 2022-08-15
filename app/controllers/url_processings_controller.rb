class UrlProcessingsController < ApplicationController
  def new
    @url_processing = UrlProcessing.new
  end

  def show # WILL BE REMOVED
    @url_processing = UrlProcessing.find(params[:id])
  end

  def create
    @url_processing = UrlProcessing.new(url_processing_params)

    if @url_processing.save
      UrlProcessingJob.perform_later(@url_processing.id)

      redirect_to @url_processing # NEEDS SHOW
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def url_processing_params
    params.require(:url_processing).permit(:input_url)
  end
end
