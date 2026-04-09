Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users,
    path: "api/v1/users",
    path_names: {
      sign_in:  "sign_in",
      sign_out: "sign_out",
      registration: "sign_up"
    },
    controllers: {
      sessions:      "api/v1/sessions",
      registrations: "api/v1/registrations"
    }

  namespace :api do
    namespace :v1 do
      namespace :auth do
        post "google_login", to: "callbacks#google_login"
      end

      resource :me, only: [:show, :update], controller: "me" do
        patch :face_photo
      end

      resources :generations, only: [:create]
      resources :garments, only: [:index, :create, :destroy] do
        collection do
          get :fit_search
        end
      end
    end
  end
end
