class EventRouter
  def initialize(handlers)
    @handlers = handlers
  end

  def dispatch(event)
    @handlers.each do |handler|
      handler.handle(event)
    end
  end
end