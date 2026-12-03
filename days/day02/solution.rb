require_relative "../../lib/aoc"

# https://adventofcode.com/2026/day/2
module AoC
  class Day02 < Solution
    ROYGBV = "roygbv".chars.freeze
    STARTING_WAYPOINT = "r".freeze

    def part1
      traverse_waypoints
    end

    def part2
      traverse_waypoints(reorder_program)
    end

    private

    def line
      lines.first
    end

    def reorder_program
      remaining_program = line.chars
      current_waypoint = STARTING_WAYPOINT

      line.size.times.map do
        furthest_waypoint = furthest_waypoint_from(current_waypoint, remaining_program.uniq)
        remaining_program.delete_at(remaining_program.index(furthest_waypoint))
        current_waypoint = furthest_waypoint
      end.join
    end

    def furthest_waypoint_from(waypoint, options)
      options.max_by { |opt| waypoint_distance(waypoint, opt) }
    end

    def waypoint_distance(waypoint1, waypoint2)
      distance = ROYGBV.index(waypoint2) - ROYGBV.index(waypoint1)
      distance.zero? ? 6 : distance % ROYGBV.size
    end

    def traverse_waypoints(program = line)
      current_waypoint = STARTING_WAYPOINT
      program.chars.sum do |next_waypoint|
        waypoint_distance(current_waypoint, next_waypoint).tap { current_waypoint = next_waypoint }
      end
    end

  end
end

# Run this file directly (e.g. RubyMine "Run current file") to see the
# example and real answers. Add -e or -i to run only one of them.
AoC::Day02.run_file if AoC.main?(__FILE__)
