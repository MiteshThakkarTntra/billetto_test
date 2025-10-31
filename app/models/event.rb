class Event < ApplicationRecord
  validates :title, :date, :description, :image_url, presence: true
end
