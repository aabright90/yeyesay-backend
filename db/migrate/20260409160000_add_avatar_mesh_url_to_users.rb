class AddAvatarMeshUrlToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :avatar_mesh_url, :text
    add_index :users, :avatar_mesh_url
  end
end