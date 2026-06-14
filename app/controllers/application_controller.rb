class ApplicationController < ActionController::API
    rescue_from ActiveRecord::RecordNotDestroyed, with: :not_destroyed

    private
    def not_destroyed(exception)
        render json: { error: exception.message }, status: :unprocessable_entity
  end
end
