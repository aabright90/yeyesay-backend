module Api
  module V1
    module Auth
      class CallbacksController < ApplicationController
        skip_before_action :verify_authenticity_token, raise: false

        # POST /api/v1/auth/google_login
        # Called by NextAuth after Google OAuth succeeds on the frontend.
        # Accepts the Google profile, finds or creates the user, and returns
        # a devise-jwt compatible token identical to what /api/v1/users/sign_in issues.
        def google_login
          profile = params.require(:profile).permit(:email, :name, :sub)
          email   = profile[:email].to_s.downcase.strip

          if email.blank?
            return render json: { error: "EMAIL_REQUIRED" }, status: :bad_request
          end

          user = User.find_or_initialize_by(email: email)

          if user.new_record?
            # Assign a secure random password — the user will only ever sign in via Google.
            random_password = SecureRandom.hex(24)
            user.password              = random_password
            user.password_confirmation = random_password
          end

          unless user.save
            return render json: {
              error:   "ACCOUNT_CREATE_FAILED",
              details: user.errors.full_messages
            }, status: :unprocessable_entity
          end

          token = issue_jwt(user)

          render json: {
            message: "Authenticated via Google.",
            token:   token,
            data: {
              id:    user.id,
              email: user.email,
            }
          }, status: :ok
        rescue ActionController::ParameterMissing => e
          render json: { error: "MISSING_PARAM: #{e.param}" }, status: :bad_request
        rescue StandardError => e
          Rails.logger.error "[Auth::Callbacks] google_login error: #{e.message}"
          render json: { error: "INTERNAL_ERROR" }, status: :internal_server_error
        end

        private

        # Generates a JWT payload that is fully compatible with the JTIMatcher
        # revocation strategy used by devise-jwt. Rotates the user's jti so
        # only this token is valid (mirrors Devise::JWT behaviour).
        def issue_jwt(user)
          new_jti    = SecureRandom.uuid
          jwt_secret = ENV["DEVISE_JWT_SECRET_KEY"] || Rails.application.credentials.secret_key_base
          exp        = Time.now.to_i + (7.days.to_i) # 7 days expiration

          payload = {
            "sub" => user.id.to_s,
            "scp" => "user",
            "aud" => nil,
            "iat" => Time.now.to_i,
            "jti" => new_jti,
            "exp" => exp,
          }.compact

          user.update_column(:jti, new_jti)

          require 'jwt'
          JWT.encode(payload, jwt_secret, "HS256")
        end
      end
    end
  end
end
