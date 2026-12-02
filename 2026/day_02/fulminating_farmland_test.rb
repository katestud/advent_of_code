require "minitest/autorun"
require_relative "fulminating_farmland"

class FulminatingFarmlandTest < Minitest::Test

  def test_that_part_one_works
    assert_equal 16, FulminatingFarmland.new("test_input.txt").execute_one

    assert_equal 3384, FulminatingFarmland.new("input.txt").execute_one
  end

  def test_that_part_two_works
    assert_equal 0, FulminatingFarmland.new("test_input.txt").execute_two

    # assert_equal 0, FulminatingFarmland.new("input.txt").execute_two
  end
end
