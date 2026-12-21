require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_ties_choose_the_smallest_numeric_id_regardless_of_log_order
    assert_equal [2, 2], Circulation.favourite([9, 2, 9, 2].freeze)
    assert_equal [2, 2], Circulation.favourite([2, 9, 2, 9].freeze)
    assert_equal [2, 1], Circulation.favourite([10, 2, 3].freeze)
  end

  def test_frequency_takes_priority_over_id
    assert_equal [9, 3], Circulation.favourite([2, 9, 9, 9, 2].freeze)
    assert_equal [4, 1], Circulation.favourite([4].freeze)
  end

  def test_empty_log_has_no_favourite
    assert_nil Circulation.favourite([].freeze)
  end
end
