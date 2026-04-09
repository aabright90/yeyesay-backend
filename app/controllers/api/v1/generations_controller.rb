module Api
  module V1
    class GenerationsController < ApplicationController
      FAL_ENDPOINT = "https://fal.run/fal-ai/flux-pro"

      BRAND_DNA = "OOPS brand aesthetic, avant-garde upcycled fashion. The garment MUST be " \
                  "constructed by splicing and repurposing the EXACT materials, colors, graphics, " \
                  "and patterns visible in the source image. Features brutalist asymmetrical " \
                  "patchwork and raw frayed exposed seams. Heavily detailed with utilitarian metal " \
                  "hardware: oversized D-rings, tactical buckles, thick chains, and safety pins. " \
                  "High-end fashion editorial, hyper-realistic physical fabric textures, 35mm film photography."

      def create
        image_url   = params[:image_url]
        user_vision = params[:user_vision]
        location    = params[:location]

        unless image_url.present? && user_vision.present?
          return render json: { error: "image_url and user_vision are required." }, status: :unprocessable_entity
        end

        full_prompt = build_prompt(user_vision, location)

        response = call_fal_api(image_url, full_prompt)

        if response.success?
          body = JSON.parse(response.body)
          result_url = body.dig("images", 0, "url") || body["image_url"] || body["url"]

          if result_url
            render json: { image_url: result_url }, status: :ok
          else
            render json: { error: "Fal.ai returned a response but no image URL was found.", raw: body }, status: :unprocessable_entity
          end
        else
          render json: {
            error: "Fal.ai request failed.",
            status: response.status,
            details: response.body
          }, status: :bad_gateway
        end
      rescue Faraday::TimeoutError
        render json: { error: "The request to Fal.ai timed out. Please try again." }, status: :gateway_timeout
      rescue Faraday::ConnectionFailed => e
        render json: { error: "Could not connect to Fal.ai: #{e.message}" }, status: :service_unavailable
      rescue JSON::ParserError => e
        render json: { error: "Failed to parse Fal.ai response: #{e.message}" }, status: :unprocessable_entity
      end

      private

      def build_prompt(user_vision, location)
        setting = location.presence || "atmospheric fashion editorial setting"

        "Shot on location in a #{setting}. A custom, industrial tailor's mannequin displaying a " \
        "completely custom upcycled garment. THE DESIGN DIRECTIVE: #{user_vision}. " \
        "STRICT BRANDING: #{BRAND_DNA} " \
        "CRITICAL INSTRUCTION: YOU ARE STRICTLY FORBIDDEN FROM CHANGING THE COLORS OR PATTERNS " \
        "OF THE INPUT IMAGE. If the input image has camo, the output MUST have camo. If the input " \
        "has pink lace, the output MUST have pink lace. Do not invent new fabrics. Merely apply " \
        "the architectural elements (seams, hardware, cuts) to the existing input pixels."
      end

      def call_fal_api(image_url, prompt)
        connection = Faraday.new(url: FAL_ENDPOINT) do |f|
          f.request :json
          f.response :raise_error
          f.options.timeout = 120
          f.options.open_timeout = 10
        end

        connection.post do |req|
          req.headers["Authorization"] = "Key #{ENV['FAL_KEY']}"
          req.headers["Content-Type"]  = "application/json"
          req.body = {
            prompt:               prompt,
            image_url:            image_url,
            image_size:           "portrait_4_3",
            num_inference_steps:  35,
            guidance_scale:       5.0,
            prompt_upsampling:    false,
            strength:             0.35
          }
        end
      rescue Faraday::ClientError, Faraday::ServerError => e
        e.response
      end
    end
  end
end
