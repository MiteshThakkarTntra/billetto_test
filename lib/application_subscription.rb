# application subscription implementation
module ApplicationSubscription
  def self.configure_event_store(event_store)
    event_store.subscribe(VoteDetailUpdate.new, to: [ DownvoteEvent, UpvoteEvent ])
  end
end
