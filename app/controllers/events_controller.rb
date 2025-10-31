class EventsController < ApplicationController
  def index
    @events = Event.all
  end

  def vote_up
    command_bus.call(VoteUpCommand.new(event_id: params[:id], user_id: current_clerk_user.id))
    redirect_to root_path, notice: "Upvoted the event."
  end

  def vote_down
    command_bus.call(VoteDownCommand.new(event_id: params[:id], user_id: current_clerk_user.id))
    redirect_to root_path, notice: "Downvoted the event."
  end
end
