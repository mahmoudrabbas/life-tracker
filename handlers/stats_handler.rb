class StatsHandler < Handler
  def initialize
    @counts = Hash.new(0)
  end

  def handle(event)
    @counts[event.type] += 1
  end

  def print_summary
    puts "\n=== Statistics ==="

    @counts.each do |type, count|
      puts "#{type}: #{count}"
    end
  end
end