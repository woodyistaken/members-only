class PostsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  def index
    @posts=Post.all
  end
  def show
    @post=Post.find(params[:id])
  end
  def new
    @post=current_user.posts.build
  end
  def create
    flash[:notice]="Signed in as #{current_user}"
    @post=current_user.posts.build(post_params)
    if @post.save
      redirect_to @post
    else
      render :new, status: :unprocessable_entity
    end
  end
  def edit
    @post=current_user.posts.find(params[:id])
  end
  def update
    @post=current_user.posts.find(params[:id])
    if @post.update(post_params)
      redirect_to @post
    else
      render :edit, status: unprocessable_entity
    end
  end
  def destroy
    Post.find(params[:id]).destroy()
  end
  private
  def post_params
    params.expect(post: [ :title, :body ])
  end
end
