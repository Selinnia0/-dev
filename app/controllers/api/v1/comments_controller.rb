class Api::V1::CommentsController < ApplicationController
  before_action :set_task

  # GET /api/v1/tasks/:task_id/comments
  def index
    render json: @task.comments.as_json(include: :user) # Yorum sahibini göster
  end

  # POST /api/v1/tasks/:task_id/comments
  def create
    @comment = @task.comments.new(comment_params)
    if @comment.save
      render json: @comment, status: :created
    else
      render json: @comment.errors, status: :unprocessable_entity
    end
  end

  private
  def set_task
    @task = Task.find(params[:task_id])
  end

  def comment_params
    # :user_id (yorumu yazan) ve :body'ye izin ver
    params.require(:comment).permit(:body, :user_id)
  end
end