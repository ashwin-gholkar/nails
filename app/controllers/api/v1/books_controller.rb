module Api
  module V1
    class BooksController < ApplicationController
  
  
      def index
      render json: Book.all
      end

      def create
        book = Book.new(book_params.merge(author_id: params[:author_id]))
        if book.save
          render json: book, status: :created
        else
          render json: book.errors, status: :unprocessable_entity
        end
      end
      
      def destroy
        book = Book.find(params[:id])
        if book.destroy
          head :no_content
        else

          render json: book.errors, status: :unprocessable_entity
        end
      end

      private

      def book_params
        params.require(:book).permit(:title, :author_id)
      end


    end
  end
end


