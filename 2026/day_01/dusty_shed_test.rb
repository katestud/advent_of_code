require "minitest/autorun"
require_relative "dusty_shed"

class DustyShedTest < Minitest::Test

  def test_that_part_one_works
    assert_equal 186276, DustyShed.new("test_input.txt").execute_one

    assert_equal 26547168, DustyShed.new("input.txt").execute_one
  end

  def test_that_part_two_works
    assert_equal 193050, DustyShed.new("test_input.txt").execute_two

    assert_equal 44242704, DustyShed.new("input.txt").execute_two
  end
end
