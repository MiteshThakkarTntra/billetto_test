# require "command_bus"
Rails.application.config.to_prepare do
  Rails.configuration.command_bus = CommandBus.new.tap do |bus|
    bus.register(VoteUpCommand, VoteHandler.new)
    bus.register(VoteDownCommand, VoteHandler.new)
  end
end
