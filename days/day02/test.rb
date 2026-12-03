require_relative "../../test/test_helper"
require_relative "solution"

class Day02Test < Minitest::Test
  # Paste the puzzle's example into example.txt and set the expected
  # answers here. Tests with a nil expectation are skipped.
  EXPECTED = {
    part1: 16,
    part2: nil,
  }.freeze

  def test_part1_example = check(:part1)

  def test_part2_example = check(:part2)

  private

  def check(part)
    expected = EXPECTED[part]
    skip "set EXPECTED[:#{part}]" if expected.nil?
    assert_equal expected, AoC::Day02.new(example).public_send(part)
  end

  def example = File.read(File.join(__dir__, "example.txt"))
end
