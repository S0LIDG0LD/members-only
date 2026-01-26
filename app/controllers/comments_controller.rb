class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    # 1. Find the Post this comment belongs to
    @post = Post.find(params[:post_id])

    # 2. Build the comment associated with the Post
    @comment = @post.comments.build(comment_params)

    # 3. Associate the comment with the Current User
    @comment.user = current_user

    if @comment.save
      redirect_to posts_path, notice: "Comment added!"
    else
      redirect_to posts_path, alert: "Comment could not be added."
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end