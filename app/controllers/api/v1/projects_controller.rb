class Api::V1::ProjectsController < ApplicationController
  before_action :set_project, only: [:show, :update]

  def index
    # Sadece /api/v1/projects/:project_id/tasks için
    if params[:project_id]
      @project = Project.find(params[:project_id])
      render json: @project.tasks
    else
      # /api/v1/projects için
      render json: Project.all.as_json(include: :client)
    end
  end

  def show
    render json: @project.as_json(include: [:client, :tasks])
  end

  def create
    @project = Project.new(project_params)
    if @project.save
      render json: @project, status: :created
    else
      render json: @project.errors, status: :unprocessable_entity
    end
  end

  def update
    if @project.update(project_params)
      render json: @project
    else
      render json: @project.errors, status: :unprocessable_entity
    end
  end

  private
  def set_project
    @project = Project.find(params[:id])
  end

  def project_params
    params.require(:project).permit(:name, :status, :client_id)
  end
end