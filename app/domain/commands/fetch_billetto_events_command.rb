# fetch billetto event command
class FetchBillettoEventsCommand
  def call
    event_fetcher = BillettoPublicApiService.new
    events = event_fetcher.fetch_events
    events.each do |event_data|
      Event.find_or_create_by!(
        title: event_data["title"],
        date: event_data["enddate"] || DateTime.now.to_s,
        description: event_data["description"],
        image_url: event_data["image_link"]
      )
    end
    Rails.configuration.event_store.publish(
      BillettoEvents.new(data: { count: events.size }),
      stream_name: "BillettoEvents"
    )
  end
end
