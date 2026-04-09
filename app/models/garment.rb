class Garment < ApplicationRecord
  belongs_to :user, optional: true

  validates :image_url,    presence: true
  validates :garment_type, presence: true

  scope :global,   -> { where(is_global_inventory: true) }
  scope :personal, -> { where(is_global_inventory: false) }
end
