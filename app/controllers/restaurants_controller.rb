class RestaurantsController < ApplicationController
  # User Story 1: Listar todos
  def index
    @restaurants = Restaurant.all
  end

  # User Story 2: Ver detalhes de um restaurante
  def show
    # O params[:id] vem da URL (ex: /restaurants/38)
    @restaurant = Restaurant.find(params[:id])
    @review = Review.new
  end
end

def new
  @restaurant = Restaurant.new # Cria uma instância vazia para o formulário
end

def create
  @restaurant = Restaurant.new(restaurant_params)
  if @restaurant.save
    redirect_to restaurant_path(@restaurant)
  else
    # Se falhar as validações, volta a mostrar o formulário com os erros
    render :new, status: :unprocessable_entity
  end
end

private

def restaurant_params
  params.require(:restaurant).permit(:name, :address, :phone_number, :category)
end
