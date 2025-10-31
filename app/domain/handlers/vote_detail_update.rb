class VoteDetailUpdate
  def call(event)
    vote_count = Vote.find_or_initialize_by(event_id: event.data[:event_id])
    if event.is_a?(UpvoteEvent)
      upvotes = vote_count.upvotes || 0
      vote_count.upvotes = upvotes + 1
    elsif event.is_a?(DownvoteEvent)
      downvotes = vote_count.downvotes || 0
      vote_count.downvotes = downvotes + 1
    end
    vote_count.save!
  end
end
