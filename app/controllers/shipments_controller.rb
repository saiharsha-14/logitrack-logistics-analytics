class ShipmentsController < ApplicationController
  before_action :set_shipment, only: %i[
    show edit update destroy
    mark_delivered mark_delayed mark_in_transit
  ]

  before_action :require_admin_or_manager, except: [:index, :show]
  

  def index
    @page = params[:page].to_i
    @page = 1 if @page < 1

    @per_page = 10
    @total_pages = (Shipment.count / @per_page.to_f).ceil

    @shipments = Shipment.includes(:warehouse)
                         .order(created_at: :desc)
                         .limit(@per_page)
                         .offset((@page - 1) * @per_page)
  end

  def show
  end

  def new
    @shipment = Shipment.new
  end

  def edit
  end

  def create
    @shipment = Shipment.new(shipment_params)

    if @shipment.save
      redirect_to @shipment, notice: "Shipment was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @shipment.update(shipment_params)
      redirect_to @shipment, notice: "Shipment was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @shipment.destroy
    redirect_to shipments_path, notice: "Shipment was successfully deleted."
  end

  def mark_delivered
    @shipment.update!(
      status: "Delivered",
      delivered_at: Time.current
    )

    redirect_to @shipment, notice: "Shipment marked as delivered."
  end

  def mark_delayed
    @shipment.update!(
      status: "Delayed"
    )

    redirect_to @shipment, notice: "Shipment marked as delayed."
  end

  def mark_in_transit
    @shipment.update!(
      status: "In Transit",
      delivered_at: nil
    )

    redirect_to @shipment, notice: "Shipment marked as in transit."
  end

  private

  def set_shipment
    @shipment = Shipment.find(params[:id])
  end

  def shipment_params
    params.require(:shipment).permit(
      :tracking_number,
      :origin,
      :destination,
      :status,
      :weight_kg,
      :distance_km,
      :estimated_delivery,
      :delivered_at,
      :warehouse_id
    )
  end
end