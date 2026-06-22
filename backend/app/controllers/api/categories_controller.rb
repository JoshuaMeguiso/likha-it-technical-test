class Api::CategoriesController < ApplicationController
  def index
    categories = Category.order(:name)
    render json: categories
  end

  def create
    category = Category.new(category_params)

    if category.save
      render json: category, status: :created
    else
      if category.errors.added?(:name, :taken)
        render json: { error: "Category already exists" }, status: :conflict
      else
        render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
      end
    end
  end

  private

  def category_params
    params.require(:category).permit(:name)
  end
end
