class CreateGarments < ActiveRecord::Migration[8.1]
  def change
    create_table :garments do |t|
      t.references :user, null: true, foreign_key: true
      t.string  :image_url
      t.string  :garment_type
      t.json    :measurements,        default: {}
      t.boolean :is_global_inventory, default: false, null: false

      t.timestamps
    end
  end
end
