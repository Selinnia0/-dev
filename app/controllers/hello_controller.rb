class HelloController < ApplicationController
  def index
    render json: { message: "Merhaba, Bu proje bir proje yönetimi apisidir. Proje Selin SAĞLAM tarafından hazırlanmıştır." }
  end
end