require_relative "../../lib/aoc"

# https://adventofcode.com/2026/day/5
module AoC
  class Day05 < Solution
    MAX_DISPLAY = 9999

    def part1
      results = (1..3).flat_map do |presses|
        buttons.repeated_permutation(presses).map { |seq| seq.reduce(0) { |value, button| button.call(value) } }
      end
      [0, *results].uniq.sum
    end

    def part2
      discovered = Set[0]
      frontier = Set[0]
      until frontier.empty?
        findings = frontier.flat_map { |current_value| press_each_button(current_value) }.to_set
        frontier = findings - discovered
        discovered.merge(frontier)
      end
      discovered.sum
    end

    private

    def buttons
      @buttons ||= lines.first.split.map { |instruction| parse_instruction(instruction) }
    end

    def press_each_button(display_value)
      buttons.map do |button|
        new_value = button.call(display_value)
        new_value > MAX_DISPLAY ? display_value : new_value
      end
    end

    def parse_instruction(instruction)
      op = case instruction
           when "[oct]" then ->(current_value) { current_value.to_s(8) }
           when "[bksp]" then ->(current_value) { current_value / 10 }
           when /\A\[(\d+)\]\z/ then suffix = $1; ->(current_value) { current_value.to_s + suffix }
           when /\A\[\*(\d+)\]\z/ then multiplier = $1.to_i; ->(current_value) { current_value * multiplier }
           when /\A\[\/(\d+)\]\z/ then divisor = $1.to_i; ->(current_value) { current_value / divisor }
           when /\A\[(\d+)->(\d+)\]\z/ then substitute = $1; replace = $2; ->(current_value) { current_value.to_s.gsub(substitute, replace) }
           else
             raise ArgumentError, "unknown button #{instruction}"
           end
      ->(current_value) { op.call(current_value).to_i }
    end
  end
end

# Run this file directly (e.g. RubyMine "Run current file") to see the
# example and real answers. Add -e or -i to run only one of them.
AoC::Day05.run_file if AoC.main?(__FILE__)
