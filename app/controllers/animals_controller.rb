class AnimalsController < ApplicationController
  before_action :require_login, except: [:index, :show]
  
  def index
    @animals = Animal.all
  end

  def show
    @animal = Animal.find(params[:id])
  end

  def new
    @animal = Animal.new
  end

  def create
    @animal = Animal.new(
      animal: params["animal"]["animal"],
      classification: params["animal"]["classification"],
      description: params["animal"]["description"]
    )

    if @animal.save
      redirect_to @animal, notice: 'Animal was saved'
    else 
      render :new
    end 
  end

  def edit
    @animal = Animal.find(params[:id])
  end
  
  def update
    @animal = Animal.find(params[:id])
    
    if @animal.update(
      animal: params["animal"]["animal"] || animal.animal,
      classification: params["animal"]["classification"] || animal.classification,
      description: params["animal"]["description"]
      ) || animal.description
      redirect_to @animal, notice: 'Animal was successfully updated.'
    else
      render :edit
    end
  end

  def destroy 
    @animal = Animal.find(params[:id])
    @animal.destroy   # not referencing line 46
    redirect_to animals_path, notice: 'Animal was successfully deleted.'
  end 

  private 

  def require_login
    unless logged_in?
      flash[:alert] = 'You must be logged in to access this.'
      redirect_to login_path
    end
  end
end
