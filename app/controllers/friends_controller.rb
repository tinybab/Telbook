class FriendsController < ApplicationController
    def index
        @friends = Friend.order("friend_id")
    end

    def show
        
    end

    #新規作成フォーム
    def new
        @friend = Friend.new()
    end

    def create
        @friend = Friend.new(params[:friend])
        if @friend.save
            redirect_to :friends, notice: "友達を登録しました。"
        else
            render "new"
        end
    end

    #更新フォーム
    def edit
        @friend = Friend.find(params[:id])
    end

    def update
        @friend = Friend.find(params[:id])
        @friend.assign_attributes(params[:friend])
        if @friend.save
            redirect_to :friends, notice: "友達を更新しました。"
        else
            render "edit"
        end
    end

    def destroy
        @friend = Friend.find(params[:id])
        @friend.destroy
        redirect_to :friends, notice: "友達を削除しました"
    end
end
