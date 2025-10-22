class User < ApplicationRecord
  # Bir kullanıcıya atanmış görevler
  has_many :tasks 
  # Bir kullanıcının yazdığı yorumlar
  has_many :comments
end