module Api
  module V1
    class RegistrationsController < Devise::RegistrationsController
      respond_to :json

      private

      def respond_with(resource, _opts = {})
        if resource.persisted?
          render json: {
            message: "Account created successfully.",
            data: {
              id:    resource.id,
              email: resource.email,
            }
          }, status: :created
        else
          render json: {
            message: "Account creation failed.",
            errors:  resource.errors.full_messages
          }, status: :unprocessable_entity
        end
      end
    end
  end
end
