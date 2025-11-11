class FriendsController < ApplicationController
    def index
        @friends = Friend.order("friend_id")
    end

    def show

    end

    def new
        @friend = Friend.new()
    end

    def create
    end

    def edit
        @friend = Friend.find(params[:id])
    end

    def destroy

    end
end
