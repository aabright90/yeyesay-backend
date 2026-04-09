module Api
  module V1
    class MeController < ApplicationController
      before_action :authenticate_user!

      # GET /api/v1/me
      def show
        render json: user_payload(current_user), status: :ok
      end

      # PATCH /api/v1/me
      def update
        if current_user.update(me_params)
          render json: user_payload(current_user), status: :ok
        else
          render json: {
            error: current_user.errors.full_messages.to_sentence,
          }, status: :unprocessable_entity
        end
      end

      # PATCH /api/v1/me/face_photo
      # Accepts multipart `face_photo` and stores it as a data URL in `face_photo_url`.
      # This keeps onboarding functional without requiring ActiveStorage setup.
      def face_photo
        uploaded = params[:face_photo]
        unless uploaded.respond_to?(:read)
          return render json: { error: "face_photo is required" }, status: :bad_request
        end

        raw = uploaded.read
        if raw.blank?
          return render json: { error: "Uploaded file is empty" }, status: :bad_request
        end

        mime = uploaded.content_type.presence || "image/jpeg"
        base64 = Base64.strict_encode64(raw)
        data_url = "data:#{mime};base64,#{base64}"

        if current_user.update(face_photo_url: data_url)
          render json: { face_photo_url: current_user.face_photo_url }, status: :ok
        else
          render json: { error: current_user.errors.full_messages.to_sentence }, status: :unprocessable_entity
        end
      end

      private

      def me_params
        allowed = params.require(:user).permit(
          :display_name,
          :phone,
          :bio,
          :pose_vibe,
          :pose_notes,
          :onboarding_complete,
          :avatar_mesh_url,
          body_profile: {},
        )

        # Keep legacy `measurements` payload compatibility by mirroring into body_profile.
        if params[:user].is_a?(ActionController::Parameters) && params[:user][:measurements].present?
          allowed[:body_profile] = params[:user][:measurements]
        end

        allowed
      end

      def user_payload(user)
        {
          id: user.id,
          email: user.email,
          display_name: user.display_name,
          phone: user.phone,
          bio: user.bio,
          onboarding_complete: user.onboarding_complete,
          body_profile: user.body_profile || {},
          pose_vibe: user.pose_vibe,
          pose_notes: user.pose_notes,
          face_photo_url: user.face_photo_url,
          avatar_mesh_url: user.avatar_mesh_url,
        }
      end
    end
  end
end
