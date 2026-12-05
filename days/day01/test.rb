require_relative "../../test/test_helper"
require_relative "solution"

class Day01Test < Minitest::Test
  # Paste the puzzle's example into example1.txt and set the expected
  # answers here. If part 2 uses a different example, put it in
  # example2.txt; otherwise part 2 also uses example1.txt.
  # Tests with a nil expectation are skipped.
  EXPECTED = {
    part1: nil,
    part2: nil,
  }.freeze

  def test_part1_example = check(1)
  def test_part2_example = check(2)

  private

  def check(part)
    expected = EXPECTED[:"part#{part}"]
    skip "set EXPECTED[:part#{part}]" if expected.nil?
    input = AoC::Day01.example_input(part)
    assert_equal expected, AoC::Day01.new(input, example: true).public_send(:"part#{part}")
  end
end
