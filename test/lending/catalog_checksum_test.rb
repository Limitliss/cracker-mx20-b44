require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_valid_isbn_uses_one_then_three_weights
    assert Catalog.checksum?('9780306406157')
    assert Catalog.checksum?('9780131103627')
  end

  def test_rejects_check_digit_valid_only_with_reversed_weights
    refute Catalog.checksum?('9780306406159')
  end

  def test_rejects_incorrect_check_digit
    refute Catalog.checksum?('9780306406158')
  end
end
