require_relative "../../lib/aoc"

# https://adventofcode.com/2026/day/3
module AoC
  class Day03 < Solution
    def initialize(input)
      super
      @trees = each_grid_position.filter_map { |char, x, y| [x, y] if char == "#" }.to_set
      @tree_xs_by_row = @trees.group_by { |_x, y| y }.transform_values { |row_trees| row_trees.map { |x, _y| x } }

    end

    def part1
      count_tree_squares
    end

    def part2
      count_rotated_tree_squares
    end

    private

    def count_tree_squares
      @trees.sum do |x, y|
        @tree_xs_by_row[y].count do |right_x|
          next false unless right_x > x

          side_length = right_x - x
          bottom_left = [x, y + side_length]
          bottom_right = [right_x, y + side_length]
          @trees.include?(bottom_left) && @trees.include?(bottom_right)
        end
      end
    end

    def count_rotated_tree_squares
      matching_sides = @trees.to_a.permutation(2).count do |(from_x, from_y), (to_x, to_y)|
        step_x = to_x - from_x
        step_y = to_y - from_y
        # rotate the side 90° to get the step to the other two corners
        third_corner = [to_x - step_y, to_y + step_x]
        fourth_corner = [from_x - step_y, from_y + step_x]
        @trees.include?(third_corner) && @trees.include?(fourth_corner)
      end
      matching_sides / 4
    end

    def each_grid_position
      return enum_for(:each_grid_position) unless block_given?

      lines.each_with_index do |row, y|
        row.chars.each_with_index do |char, x|
          yield char, x, y
        end
      end
    end
  end
end

# Run this file directly (e.g. RubyMine "Run current file") to see the
# example and real answers. Add -e or -i to run only one of them.
AoC::Day03.run_file if AoC.main?(__FILE__)
