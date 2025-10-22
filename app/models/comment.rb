class Comment < ApplicationRecord
  belongs_to :task
  # 'user' burada yorumu yazan kişidir (author)
  belongs_to :user
end