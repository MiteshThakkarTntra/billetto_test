class VoteHandler
  def call(command)
   case command
   when VoteUpCommand
     Rails.configuration.event_store.publish(
       UpvoteEvent.new(data: { event_id: command.event_id, user_id: command.user_id }),
       stream_name: "UpvoteEvent"
     )
   when VoteDownCommand
     Rails.configuration.event_store.publish(
       DownvoteEvent.new(data: { event_id: command.event_id, user_id: command.user_id }),
       stream_name: "DownvoteEvent"
     )
   else
     raise "Unknown command type: #{command.class}"
   end
  end
end
