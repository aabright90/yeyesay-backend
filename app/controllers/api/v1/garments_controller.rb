module Api
  module V1
    class GarmentsController < ApplicationController
      before_action :authenticate_user!, except: [:index, :fit_search]
      before_action :set_garment,        only: [:destroy]

      # GET /api/v1/garments
      # Returns global inventory plus the current user's own garments.
      # Unauthenticated users receive global inventory only.
      def index
        global_garments = Garment.where(is_global_inventory: true)

        user_garments =
          if user_signed_in?
            current_user.garments.where(is_global_inventory: false)
          else
            Garment.none
          end

        garments = global_garments.or(user_garments).order(created_at: :desc)

        render json: {
          data:  garments.as_json(except: [:updated_at]),
          count: garments.count
        }, status: :ok
      end

      # POST /api/v1/garments
      def create
        garment = current_user.garments.build(garment_params)

        if garment.save
          render json: {
            message: "Garment saved.",
            data:    garment.as_json(except: [:updated_at])
          }, status: :created
        else
          render json: {
            message: "Failed to save garment.",
            errors:  garment.errors.full_messages
          }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/garments/:id
      def destroy
        if @garment.user == current_user
          @garment.destroy
          render json: { message: "Garment deleted." }, status: :ok
        else
          render json: { message: "You can only delete your own garments." }, status: :forbidden
        end
      end

      # GET /api/v1/garments/fit_search
      # Filters global inventory by measurement proximity.
      # Uses Ruby-level filtering for SQLite compatibility in development.
      def fit_search
        bust_slider  = params[:bust].to_i
        waist_slider = params[:waist].to_i
        hips_slider  = params[:hips].to_i
        tolerance    = 2

        garments = Garment.where(is_global_inventory: true).to_a

        if bust_slider > 0 || waist_slider > 0 || hips_slider > 0
          garments = garments.select do |g|
            m        = g.measurements || {}
            bust_ok  = bust_slider  == 0 || (m["bust"].to_i  - bust_slider).abs  <= tolerance
            waist_ok = waist_slider == 0 || (m["waist"].to_i - waist_slider).abs <= tolerance
            hips_ok  = hips_slider  == 0 || (m["hips"].to_i  - hips_slider).abs  <= tolerance
            bust_ok && waist_ok && hips_ok
          end
        end

        render json: {
          data:  garments.map { |g| g.as_json(except: [:updated_at]) },
          count: garments.length
        }, status: :ok
      end

      private

      def set_garment
        @garment = Garment.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { message: "Garment not found." }, status: :not_found
      end

      def garment_params
        params.require(:garment).permit(:image_url, :garment_type, measurements: {})
      end
    end
  end
end
