require_relative "../../test/test_helper"
require_relative "solution"

class Day05Test < Minitest::Test
  # Paste the puzzle's example into example1.txt and set the expected
  # answers here. If part 2 uses a different example, put it in
  # example2.txt; otherwise part 2 also uses example1.txt.
  # Tests with a nil expectation are skipped.
  EXPECTED = {
    part1: 4268,
    part2: 35332647,
  }.freeze

  def test_part1_example = check(1)

  def test_part2_example = check(2)

  private

  def check(part)
    expected = EXPECTED[:"part#{part}"]
    skip "set EXPECTED[:part#{part}]" if expected.nil?
    input = AoC::Day05.example_input(part)
    assert_equal expected, AoC::Day05.new(input, example: true).public_send(:"part#{part}")
  end
end
