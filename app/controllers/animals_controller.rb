class AnimalsController < ApplicationController
  before_action :set_animal, only: [ :show, :destroy ]

  def index
    @animals = Animal.all
  end

  def show
  end

  def new
    @animal = Animal.new
  end

  def create
    @animal = Animal.new(animal_params)
    if @animal.save
      redirect_to animal_path(@animal)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @animal.destroy
    redirect_to animals_path
  end

  private

  def animal_params
    params.require(:animal).permit(:kind, :description, :address, :found_at)
  end

  def set_animal
    @animal = Animal.find(params[:id])
  end
end
