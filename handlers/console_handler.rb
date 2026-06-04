class ConsoleHandler < Handler
  def handle(event)
    puts "[#{event.timestamp}] #{event.type.upcase} - #{event.description} (#{event.duration} min)"
  end
end