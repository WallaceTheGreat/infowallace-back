class Api::V1::UsersController < ApplicationController
  # GET /api/v1/users
  def index
    @users = User.all
    render json: @users
  end

  # GET /api/v1/users/:id
  def show
    @user = User.find(params[:id])
    render json: @user
  end

  def following
    user = User.find(params[:id])
    @followed_users = User.joins(:followers)
                          .where(user_subscriptions: { follower_id: user.id })
    render json: @followed_users
  end

  # GET /api/v1/users/:id/picture
  def picture
    user = User.find(params[:id])

    if user.pfp_path.present?
      image_path = Rails.root.join("public", user.pfp_path)

      if File.exist?(image_path)
        send_file image_path, type: "image/jpeg", disposition: "inline"
      else
        render json: { error: "File not found" }, status: :not_found
      end
    else
      render json: { error: "User has no profile picture" }, status: :not_found
    end
  end
end
