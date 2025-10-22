class Api::V1::ClientsController < ApplicationController
  def index
    render json: Client.all
  end

  def show
    @client = Client.find(params[:id])
    render json: @client.as_json(include: :projects) # Müşterinin projelerini de göster
  end

  def create
    @client = Client.new(client_params)
    if @client.save
      render json: @client, status: :created
    else
      render json: @client.errors, status: :unprocessable_entity
    end
  end

  private
  def client_params
    params.require(:client).permit(:name, :email)
  end
end