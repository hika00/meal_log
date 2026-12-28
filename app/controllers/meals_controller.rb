class MealsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_meal, only: %i[show edit update destroy]

  def new
    @meal = Meal.new
  end

  def create
    @meal = current_user.meals.new(meal_params)

    if @meal.save
      redirect_to meals_path(date: @meal.recorded_on), notice: "食事を記録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @date = parse_date(params[:date])
    @prev_date = @date - 1.day
    @next_date = @date + 1.day

    @meals = current_user.meals
                         .where(recorded_on: @date)
                         .order(eaten_at: :desc, created_at: :desc)

    @total_protein = @meals.sum(:protein)
    @total_fat = @meals.sum(:fat)
    @total_carb = @meals.sum(:carb)
    @total_calories = @meals.sum(:calories)

    goal = current_user&.goal

    @target_protein = goal&.target_protein || 150.0
    @target_fat = goal&.target_fat || 50.0
    @target_carb = goal&.target_carb || 250.0
    @target_calories = goal&.target_calories || 2050.0
  end

  def edit
  end

  def update
    if @meal.update(meal_params)
      redirect_to meals_path(date: @meal.recorded_on), notice: "食事記録を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def show
  end

  def destroy
    back_date = @meal.recorded_on || Date.current
    @meal.destroy

    redirect_to meals_path(date: back_date), notice: "削除しました", status: :see_other
  end

  private

  def set_meal
    @meal = current_user.meals.find(params[:id])
  end

  def meal_params
    params.require(:meal).permit(:recorded_on, :eaten_at, :meal_type, :name, :protein, :fat, :carb, :calories)
  end

  def parse_date(date_param)
    return Date.current if date_param.blank?

    Date.parse(date_param)
  end
end
