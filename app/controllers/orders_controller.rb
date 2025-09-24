class OrdersController < ApplicationController
  before_action :set_order, only: %i[ update ]

  # GET /orders or /orders.json
  def index
    @orders = Order.where(state: "OPEN")
  end

  # PATCH/PUT /orders/1 or /orders/1.json
  def update
    respond_to do |format|
      if @order.update(order_params)
        format.html { redirect_to orders_path, notice: "Order was successfully completed.", status: :see_other }
        format.json { render :index, status: :ok }
      else
        format.html { render :index, status: :unprocessable_entity }
        format.json { render json: @order.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_order
      @order = Order.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def order_params
      params.expect(order: [ :state ])
    end
end
