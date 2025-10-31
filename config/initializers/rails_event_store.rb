# config/initializers/rails_event_store.rb
require "rails_event_store"

Rails.configuration.to_prepare do
  event_store = RailsEventStore::JSONClient.new
  ApplicationSubscription.configure_event_store(event_store)
  Rails.configuration.event_store = event_store
end
