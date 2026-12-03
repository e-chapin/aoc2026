require_relative "../../lib/aoc"

# https://adventofcode.com/2026/day/1
module AoC
  class Day01 < Solution
    def part1
      most_frequent_ids.reduce(:*)
    end

    def part2
      least_frequent_ids.reduce(:*)
    end

    def most_frequent_ids(n: 3)
      sorted_tally.first(n).map { |id, _| id.to_i }
    end

    def least_frequent_ids(n: 3)
      sorted_tally.last(n).map { |id, _| id.to_i }
    end

    private

    def sorted_tally
      @sorted_tally ||= lines.tally.sort_by { |_, v| -v }
    end
  end
end

AoC::Day01.run_file if AoC.main?(__FILE__)
