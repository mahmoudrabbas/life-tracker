
require_relative 'event'
require_relative 'event_router'

require_relative 'handlers/handler'
require_relative 'handlers/console_handler'
require_relative 'handlers/file_handler'
require_relative 'handlers/stats_handler'


console_handler = ConsoleHandler.new
file_handler = FileHandler.new
stats_handler = StatsHandler.new

router = EventRouter.new([
  console_handler,
  file_handler,
  stats_handler
])


loop do
  puts "\n=== LifeTrack ==="
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"

  print "Choose an option: "
  choice = gets.to_i

  break if choice == 5

  event_type =
    case choice
    when 1 then "work"
    when 2 then "study"
    when 3 then "exercise"
    when 4 then "meal"
    else
      puts "Invalid option"
      next
    end

  print "Description: "
  description = gets.chomp

  print "Duration (minutes): "
  duration = gets.to_i

  event = Event.new(
    event_type,
    description,
    duration
  )

  router.dispatch(event)

  puts "Event logged."
end