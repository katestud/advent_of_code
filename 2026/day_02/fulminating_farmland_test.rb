require "minitest/autorun"
require_relative "fulminating_farmland"

class FulminatingFarmlandTest < Minitest::Test

  def test_that_part_one_works
    assert_equal 16, FulminatingFarmland.new(file_name: "test_input.txt").execute_one

    assert_equal 3384, FulminatingFarmland.new(file_name: "input.txt").execute_one
  end

  def test_that_part_two_works
    assert_equal 32, FulminatingFarmland.new(program_text: "rybryb").execute_two

    assert_equal 103, FulminatingFarmland.new(program_text: "roygbvroygbvroygbv").execute_two


    assert_equal 5587, FulminatingFarmland.new(file_name: "input.txt").execute_two
  end
end
