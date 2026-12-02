require_relative "../../src/toolkit"

class DustyShed

  def initialize(file_name = "input.txt")
    @ids_by_count = File.readlines(file_name, chomp: true).map(&:to_i).tally
  end

  def execute_one
    @ids_by_count.max_by(3) { |k, v| v }.map { |a| a.first }.reduce(:*)
  end

  def execute_two
    @ids_by_count.min_by(3) { |k, v| v }.map { |a| a.first }.reduce(:*)
  end
end
