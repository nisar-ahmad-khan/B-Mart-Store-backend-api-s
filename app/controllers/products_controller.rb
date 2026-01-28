class ProductsController < ApplicationController
  before_action :set_product, only: %i[ show update destroy ]
  skip_before_action :authenticate_user!, only: %i[index show]
  # GET /products
  def index
    @products = Product.all
    render json: @products
  end

  

  # GET /products/1
  def show
    authorize @product
    render json: @product
  end  

  # POST /products
  def create
    @product = current_user.products.build(product_params)

    authorize @product

    if @product.save
      render json: @product, status: :created, location: @product
    else
      render json: @product.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /products/1
  def update
    authorize @product
    if @product.update(product_params)
      render json: @product
    else
      render json: @product.errors, status: :unprocessable_content
    end
  end

  # DELETE /products/1
  def destroy
    authorize @product
   if @product.destroy!
    render json: {message: "Product has been deleted"}, status: :ok
   end

  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_product
      @product = Product.find(params.expect(:id))
    end



    # Only allow a list of trusted parameters through.
    def product_params
      params.expect(product: [ :name, :description, :price ,:active , :qty, :category_id])
    end
end
