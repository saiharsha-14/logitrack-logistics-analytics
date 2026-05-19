class WarehousesController < ApplicationController
  before_action :set_warehouse, only: %i[ show edit update destroy ]
  before_action :require_admin, except: [:index, :show]
  
  
  # GET /warehouses or /warehouses.json
  def index
    @page = params[:page].to_i
    @page = 1 if @page < 1
  
    @per_page = 6
    @total_pages = (Warehouse.count / @per_page.to_f).ceil
  
    @warehouses = Warehouse.order(created_at: :desc)
                           .limit(@per_page)
                           .offset((@page - 1) * @per_page)
  end
  
  # GET /warehouses/1 or /warehouses/1.json
  def show
  end

  # GET /warehouses/new
  def new
    @warehouse = Warehouse.new
  end

  # GET /warehouses/1/edit
  def edit
  end

  # POST /warehouses or /warehouses.json
  def create
    @warehouse = Warehouse.new(warehouse_params)

    respond_to do |format|
      if @warehouse.save
        format.html { redirect_to @warehouse, notice: "Warehouse was successfully created." }
        format.json { render :show, status: :created, location: @warehouse }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @warehouse.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /warehouses/1 or /warehouses/1.json
  def update
    respond_to do |format|
      if @warehouse.update(warehouse_params)
        format.html { redirect_to @warehouse, notice: "Warehouse was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @warehouse }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @warehouse.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /warehouses/1 or /warehouses/1.json
  def destroy
    @warehouse.destroy!

    respond_to do |format|
      format.html { redirect_to warehouses_path, notice: "Warehouse was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_warehouse
      @warehouse = Warehouse.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def warehouse_params
      params.require(:warehouse).permit(:name, :city, :capacity, :current_stock, :latitude, :longitude)
    end
end
