class TablesController < ApplicationController
  before_action :set_table, only: %i[ show edit update destroy ]

  def index
    @tables = Table.all
  end

  def show
  end

  def new
    @table = Table.new
  end

  def edit
  end

  def create
    @table = Table.new(table_params)

    respond_to do |format|
      if @table.save
        format.html { redirect_to @table, notice: "Table was successfully created." }
        format.json { render :show, status: :created, location: @table }
        format.turbo_stream
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @table.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace(@table, partial: 'tables/form', locals: { table: @table }) }
      end
    end
  end

  def update
    respond_to do |format|
      if @table.update(table_params)
        format.html { redirect_to @table, notice: "Table was successfully updated." }
        format.json { render :show, status: :ok, location: @table }
        format.turbo_stream
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @table.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace(@table, partial: 'tables/form', locals: { table: @table }) }
      end
    end
  end

  def destroy
    @table.destroy!

    respond_to do |format|
      format.html { redirect_to tables_url, status: :see_other, notice: "Table was successfully destroyed." }
      format.json { head :no_content }
      format.turbo_stream
    end
  end

  private

    def set_table
      @table = Table.find(params[:id])
    end

    def table_params
      params.require(:table).permit(:number, :status)
    end
end