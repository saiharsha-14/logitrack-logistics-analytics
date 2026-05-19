class TrackingController < ApplicationController
  def index
  end

  def search
    tracking_number = params[:tracking_number].to_s.strip.upcase
    redirect_to tracking_result_path(tracking_number: tracking_number)
  end

  def show
    @tracking_number = params[:tracking_number]
    @shipment = Shipment.find_by(tracking_number: @tracking_number)
  end
end