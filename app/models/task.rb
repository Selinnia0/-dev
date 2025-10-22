class Task < ApplicationRecord
  belongs_to :project
  # 'user' burada görevin atandığı kişidir (assignee)
  belongs_to :user 
  has_many :comments
end