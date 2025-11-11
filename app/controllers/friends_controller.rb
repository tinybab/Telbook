class FriendsController < ApplicationController
    def index
        @friends = Friend.order("friend_id")
    end

    def show
        
    end

    def new
    end

    def create
        
    end

    def edit

    end

    def destroy

    end
end
