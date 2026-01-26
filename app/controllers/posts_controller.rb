class PostsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  # I don't have this actions right now
  # before_action :set_post, only: %i[ show edit update destroy ]

  # GET /posts or /posts.json
  def index
    @posts = Post.all
  end

  # Commented out because there's no such action
  # GET /posts/1 or /posts/1.json
  # def show
  # end

  # GET /posts/new
  def new
    @post = Post.new
  end

  # Commented out because there's no such action
  # GET /posts/1/edit
  # def edit
  # end

  # POST /posts or /posts.json
  def create
    # @post = Post.new(post_params)

    # NEW: Build the post specifically for the current_user
    # This automatically sets the 'author_id' (or user_id) on the new Post
    @post = current_user.posts.build(post_params)
    
    respond_to do |format|
      if @post.save
        # Commented because we have no show action
        # format.html { redirect_to @post, notice: "Post was successfully created." }
        format.html { redirect_to posts_url, notice: "Post was created." }
        # If you aren't building a mobile app or API you don't need this
        # format.json { render :show, status: :created, location: @post }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end

  # Commented out because there's no such action
  # PATCH/PUT /posts/1 or /posts/1.json
  # def update
  #   respond_to do |format|
  #     if @post.update(post_params)
  #       format.html { redirect_to @post, notice: "Post was successfully updated.", status: :see_other }
  #       format.json { render :show, status: :ok, location: @post }
  #     else
  #       format.html { render :edit, status: :unprocessable_entity }
  #       format.json { render json: @post.errors, status: :unprocessable_entity }
  #     end
  #   end
  # end

  # Commented out because there's no such action
  # DELETE /posts/1 or /posts/1.json
  # def destroy
  #   @post.destroy!

  #   respond_to do |format|
  #     format.html { redirect_to posts_path, notice: "Post was successfully destroyed.", status: :see_other }
  #     format.json { head :no_content }
  #   end
  # end

  private
    # Use callbacks to share common setup or constraints between actions.
    # I don't have the actions using this right now
    # def set_post
    #   @post = Post.find(params.expect(:id))
    # end

    # Only allow a list of trusted parameters through.
    def post_params
      params.expect(post: [ :title, :body ])
    end
end
