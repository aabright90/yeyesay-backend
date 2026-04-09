module Api
  module V1
    class SessionsController < Devise::SessionsController
      respond_to :json

      private

      def respond_with(resource, _opts = {})
        render json: {
          message: "Logged in successfully.",
          data: {
            id:    resource.id,
            email: resource.email,
          }
        }, status: :ok
      end

      def respond_to_on_destroy
        token = request.headers["Authorization"]&.split(" ")&.last

        if token.blank?
          render json: { message: "No token provided." }, status: :unauthorized
          return
        end

        begin
          payload = JWT.decode(
            token,
            Rails.application.credentials.secret_key_base,
            true,
            algorithms: ["HS256"]
          ).first

          @current_user = User.find(payload["sub"])
        rescue JWT::DecodeError, ActiveRecord::RecordNotFound
          @current_user = nil
        end

        if @current_user
          render json: { message: "Logged out successfully." }, status: :ok
        else
          render json: { message: "Logout failed — token invalid or already expired." }, status: :unauthorized
        end
      end
    end
  end
end
