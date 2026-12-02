require_relative "../../src/toolkit"

class DustyShed

  def initialize(file_name = "input.txt")
    @input = File.readlines(file_name, chomp: true).map(&:to_i)
  end

  def execute_one
    @input.tally.max_by(3) { |k, v| v }.map { |a| a.first }.reduce(:*)
  end

  def execute_two
    @input.length
  end
end
