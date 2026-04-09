class AddOnboardingFieldsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :display_name, :string
    add_column :users, :phone, :string
    add_column :users, :bio, :text
    add_column :users, :onboarding_complete, :boolean, null: false, default: false
    add_column :users, :body_profile, :json, null: false, default: {}
    add_column :users, :pose_vibe, :string
    add_column :users, :pose_notes, :text
    add_column :users, :face_photo_url, :text
  end
end
