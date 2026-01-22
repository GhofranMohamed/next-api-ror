class PostsController < ApplicationController
  def index
    @posts = Post.all
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(allowed_post_params)
    if @post.save
      flash[:success] = "Post created successfully!"
      redirect_to post_path(@post.id) # or redirect_to @post
    else
      flash.now[:error] = "Failed to create post."
      render :new, status: :unprocessable_entity
    end
  end

  private
  # Strong Parameters
  def allowed_post_params
    params.expect(post: [ :title, :body, :author_id ])
    # params.require(:post).permit(:title, :body, :author_id) //Before rails 8
  end
end
