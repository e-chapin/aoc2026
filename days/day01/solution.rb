require_relative "../../lib/aoc"

# https://adventofcode.com/2026/day/1
module AoC
  class Day01 < Solution
    def part1
      top.reduce(:*)
    end

    def part2
    end

    def id_map(lines)
      frequency = Hash.new(0)
      lines.map { |line| frequency[line] = frequency[line].to_i + 1 }
      frequency
    end

    def top(n: 3)
      id_map(lines).sort_by { |_, v| -v }.first(n).flat_map{|arr| arr[0].to_i}
    end


  end
end

AoC::Day01.run_file if AoC.main?(__FILE__)
