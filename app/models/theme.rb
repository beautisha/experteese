class Theme < ApplicationRecord
  has_many :images
  scope :find_theme_id, -> (theme) {
    select('id').where(name:theme)
  }
end
