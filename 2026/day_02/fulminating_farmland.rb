require_relative "../../src/toolkit"

class FulminatingFarmland

  def initialize(file_name: "", program_text: "")
    @instructions = if program_text.length > 0
      program_text.each_char.to_a
    else
      File.readlines(file_name, chomp: true).first.each_char.to_a
    end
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
    traveled = 0
    # the best next thing would be current pos value
    # otherwise the next best thing would be @rainbow[-1] and so on
    arr = [0] + (-5..-1).to_a.reverse
    while @instructions.length > 0
      arr.each do |next_best_ideal_index|
        next_best_ideal_val = @rainbow[next_best_ideal_index]
        i = @instructions.index(next_best_ideal_val)
        next unless i
        @rainbow.rotate!(next_best_ideal_index)
        traveled += (6 + next_best_ideal_index)
        @instructions.delete_at(i)
        break
      end
    end
    traveled
  end
end
