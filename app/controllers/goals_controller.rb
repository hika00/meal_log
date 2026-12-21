class GoalsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_goal

  def show
  end

  def edit
  end

  def update
    if @goal.update(goal_params)
      redirect_to meals_path, notice: "目標を更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_goal
    @goal = current_user.goal || current_user.build_goal
  end

  def goal_params
    params.require(:goal).permit(:target_protein, :target_fat, :target_carb, :target_calories)
  end
end
