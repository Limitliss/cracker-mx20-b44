require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesRefundTest < Minitest::Test
  def test_rounds_pro_rata_amount_to_nearest_cent
    assert_equal 67, Fees.refund(100, 2, 3)
    assert_equal 33, Fees.refund(100, 1, 3)
    assert_equal 3, Fees.refund(5, 1, 2)
  end

  def test_unused_term_endpoints
    assert_equal 0, Fees.refund(100, 0, 3)
    assert_equal 100, Fees.refund(100, 3, 3)
    assert_equal 0, Fees.refund(0, 2, 3)
  end

  def test_large_amounts_remain_exact
    assert_equal 5_000_000_000_000_001, Fees.refund(10_000_000_000_000_001, 1, 2)
  end
end
