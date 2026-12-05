require_relative "../../lib/aoc"

# https://adventofcode.com/2026/day/4
module AoC
  class Day04 < Solution
    def part1
      lines.sum { |barcode| fewest_instructions(barcode) }
    end

    def part2
      fewest_instructions(lines.join(''))
    end

    private

    def fewest_instructions(barcode)
      (1..).find do |instruction_count|
        groups = barcode.chars.group_by.with_index { |_char, i| i % instruction_count }
        groups.values.all? { |group| (group - ["?"]).uniq.size <= 1 }
      end
    end
  end
end

# Run this file directly (e.g. RubyMine "Run current file") to see the
# example and real answers. Add -e or -i to run only one of them.
AoC::Day04.run_file if AoC.main?(__FILE__)
