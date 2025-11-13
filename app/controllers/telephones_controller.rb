class TelephonesController < ApplicationController
  def index
    @friend = Friend.find(params[:friend_id])
    @telephones = @friend.telephones
    @telephone = Telephone.new()
  end

  def create
    @friend = Friend.find(params[:friend_id])
    @telephone = @friend.telephones.new(params[:telephone])
    if @telephone.save
      redirect_to [@friend, :telephones], notice: "電話番号を登録しました。"
    else
      @telephones = @friend.telephones.where.not(id: nil)
      render "index"
    end
  end

  def destroy
    @friend = Friend.find(params[:friend_id])
    @telephone = @friend.telephones.find(params[:id])
    @telephone.destroy
    redirect_to [@friend, :telephones], notice: "電話番号を削除しました。"
  end
end
