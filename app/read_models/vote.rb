class Vote < ApplicationRecord
  validates :event_id, presence: true
end
