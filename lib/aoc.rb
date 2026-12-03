require "set"

module AoC
  YEAR = Integer(ENV.fetch("AOC_YEAR", 2026))
  ROOT = File.expand_path("..", __dir__)

  def self.day_dir(day) = File.join(ROOT, "days", format("day%02d", day))
  def self.class_name(day) = format("Day%02d", day)

  # Base class for every day. Subclass it, implement part1/part2,
  # and use the parsing helpers below on `input`.
  class Solution
    attr_reader :input

    def initialize(input)
      @input = input
    end

    def part1 = nil
    def part2 = nil

    # --- parsing helpers ---------------------------------------------------
    def lines      = input.lines(chomp: true)
    def paragraphs = input.split(/\n\s*\n/).map(&:strip)
    def ints       = input.scan(/-?\d+/).map(&:to_i)
    def line_ints  = lines.map { _1.scan(/-?\d+/).map(&:to_i) }
    def chars_grid = lines.map(&:chars)
    def grid       = Grid.parse(input)
  end
end

require_relative "aoc/grid"
