class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Add this line so you can call current_user.posts
  # We specify 'Post' because the relationship is likely named 'posts'
  has_many :posts, dependent: :destroy

  # Add this line so you can call current_user.posts
  # We specify 'Post' because the relationship is likely named 'comments'
  has_many :comments, dependent: :destroy
end
