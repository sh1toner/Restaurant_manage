class OrderItemsController < ApplicationController
  before_action :set_order_item, only: %i[ show edit update destroy ]

  def index
    @order_items = OrderItem.all
  end

  def show
  end

  def new
    @order_item = OrderItem.new
  end

  def edit
  end

  def create
    @order_item = OrderItem.new(order_item_params)

    respond_to do |format|
      if @order_item.save
        format.html { redirect_to @order_item, notice: "Order item was successfully created." }
        format.json { render :show, status: :created, location: @order_item }
        format.turbo_stream
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @order_item.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace(@order_item, partial: 'order_items/form', locals: { order_item: @order_item }) }
      end
    end
  end


  def update
    respond_to do |format|
      if @order_item.update(order_item_params)
        format.html { redirect_to @order_item, notice: "Order item was successfully updated." }
        format.json { render :show, status: :ok, location: @order_item }
        format.turbo_stream
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @order_item.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace(@order_item, partial: 'order_items/form', locals: { order_item: @order_item }) }
      end
    end
  end


  def destroy
    @order_item.destroy!

    respond_to do |format|
      format.html { redirect_to order_items_url, status: :see_other, notice: "Order item was successfully destroyed." }
      format.json { head :no_content }
      format.turbo_stream
    end
  end

  private

    def set_order_item
      @order_item = OrderItem.find(params[:id])
    end

    def order_item_params
      params.require(:order_item).permit(:order_id, :dish_id, :quantity)
    end
end