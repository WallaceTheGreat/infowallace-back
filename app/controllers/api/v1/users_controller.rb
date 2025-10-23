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
end
