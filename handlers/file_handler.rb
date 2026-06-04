class FileHandler < Handler
  def handle(event)
    File.open("events.log", "a") do |file|
      file.puts "[#{event.timestamp}] #{event.type.upcase} - #{event.description} (#{event.duration} min)"
    end
  end
end