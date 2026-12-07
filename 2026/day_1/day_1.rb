# https://adventofcode.com/2026/day/1
require 'pry'

# ruby 2026/day_1/day_1.rb          -> real input
# ruby 2026/day_1/day_1.rb example  -> example from the puzzle text
file = ARGV[0] == 'example' ? 'day_1_example.txt' : 'day_1_input.txt'
@lines = File.readlines(File.join(__dir__, file), chomp: true)
@array_with_count = @lines.map(&:to_i).each_with_object(Hash.new(0)) { |value, h| h[value] += 1 }

def challenge_1
  final_array = @array_with_count.sort_by { |_, count| -count }.slice(0, 3)
  final_array.map(&:first).reduce(:*)
end

p challenge_1

def challenge_2
  final_array = @array_with_count.sort_by { |_, count| -count }.reverse.slice(0, 3)
  final_array.map(&:first).reduce(:*)
end

p challenge_2
