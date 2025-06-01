class ProductsController < ApplicationController

  before_action :authenticate_user!
  before_action :set_product, only: %i[ show edit update destroy]

  #skip_before_action :authenticate_user!, only: [:index, :show]
   skip_before_action :authenticate_user!, only: [:index, :show]
  #skip_before_action :verify_authenticity_token, only: [:create]
  
  def index
    @products = Product.all
  end

  def show
   # @product = Product.find(params[:id])
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end

   def edit
   # @product = Product.find(params[:id])
      


  end

  def update
    @product = Product.find(params[:id])
    if @product.update(product_params)
      redirect_to @product
    else
      render :edit, status: :unprocessable_entity
    end
  end


  def destroy
    @product.destroy
    redirect_to products_path
  end



   private

     def set_product
      @product = Product.find(params[:id])
    end


    def product_params
      params.require(:product).permit(:name,:apellido,:telefono,:description,:featured_image)

    end

end
