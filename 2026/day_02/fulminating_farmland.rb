require_relative "../../src/toolkit"

class FulminatingFarmland

  def initialize(file_name = "input.txt")
    @instructions = File.readlines(file_name, chomp: true).first.each_char
    @rainbow = "roygbv".each_char.to_a
  end

  def execute_one
    traveled = 0
    @instructions.each do |i|
      where_to_go = @rainbow.index(i)
      if where_to_go == 0
        traveled += @rainbow.length
      else
        @rainbow.rotate!(where_to_go)
        traveled += where_to_go
      end
    end
    traveled
  end

  def execute_two
    0
  end
end
