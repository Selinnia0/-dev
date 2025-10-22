class Api::V1::TasksController < ApplicationController
  before_action :set_task, only: [:show, :update, :destroy]

  # GET /api/v1/projects/:project_id/tasks
  def index
    @project = Project.find(params[:project_id])
    render json: @project.tasks.as_json(include: :user)
  end

  # GET /api/v1/tasks/:id
  def show
    render json: @task.as_json(include: [:project, :user, :comments])
  end

  # POST /api/v1/tasks
  def create
    @task = Task.new(task_params)
    if @task.save
      render json: @task, status: :created
    else
      render json: @task.errors, status: :unprocessable_entity
    end
  end

  # PATCH /api/v1/tasks/:id
  def update
    if @task.update(task_params)
      render json: @task
    else
      render json: @task.errors, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/tasks/:id
  def destroy
    @task.destroy
    head :no_content
  end

  private
  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description, :priority, :project_id, :user_id)
  end
end