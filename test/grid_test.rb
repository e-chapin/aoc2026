require_relative "test_helper"

class GridTest < Minitest::Test
  def setup
    @grid = AoC::Grid.parse("#.S\n...\n.#.\n")
  end

  def test_dimensions
    assert_equal [3, 3], [@grid.width, @grid.height]
  end

  def test_lookup_and_find
    assert_equal Complex(2, 0), @grid.find_first("S")
    assert_equal [Complex(0, 0), Complex(1, 2)], @grid.find_all_of("#")
    assert_nil @grid[Complex(5, 5)]
  end

  def test_neighbors_stay_in_bounds
    assert_equal [Complex(1, 0), Complex(0, 1)].sort_by(&:rect), @grid.neighbors(0).sort_by(&:rect)
  end

  def test_turning
    assert_equal AoC::Grid::RIGHT, AoC::Grid::UP * 1i
  end

  def test_round_trip
    assert_equal "#.S\n...\n.#.", @grid.to_s
  end
end
