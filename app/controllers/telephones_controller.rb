class TelephonesController < ApplicationController
    def index
        @telephones = Telephone.order("id")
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
