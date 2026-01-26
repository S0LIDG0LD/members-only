class Post < ApplicationRecord
  belongs_to :user

  # NEW: A post has many comments
  # dependent: :destroy means if you delete a Post, its comments are deleted too
  has_many :comments, dependent: :destroy
end
