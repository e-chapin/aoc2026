require "set"
require "benchmark"

module AoC
  YEAR = Integer(ENV.fetch("AOC_YEAR", 2026))
  ROOT = File.expand_path("..", __dir__)

  def self.day_dir(day) = File.join(ROOT, "days", format("day%02d", day))
  def self.class_name(day) = format("Day%02d", day)

  # Base class for every day. Subclass it, implement part1/part2,
  # and use the parsing helpers below on `input`.
  # True when `file` is the script Ruby was started with, e.g. RubyMine's
  # "Run current file" or `ruby days/day01/solution.rb`. False when it's
  # only being required (by bin/aoc or a test).
  def self.main?(file) = File.expand_path($PROGRAM_NAME) == File.expand_path(file)

  class Solution
    attr_reader :input

    def self.day = name[/\d+\z/].to_i
    def self.input_path(example: false) = File.join(AoC.day_dir(day), example ? "example.txt" : "input.txt")

    # Prints both parts (or just `only`) with timings. Returns false if the
    # input file is missing or empty.
    def self.run(example: false, only: nil)
      path = input_path(example:)
      text = File.exist?(path) ? File.read(path) : ""
      label = "Day #{day}#{' (example)' if example}"
      return puts("#{label}: #{File.basename(path)} is empty") || false if text.strip.empty?

      solver = new(text)
      puts label
      [1, 2].each do |n|
        next if only && only != n

        result = nil
        secs = Benchmark.realtime { result = solver.public_send(:"part#{n}") }
        printf("  Part %d: %-20s (%.1f ms)\n", n, result.inspect, secs * 1000)
      end
      true
    end

    # Used when a solution file is run directly: shows the example results,
    # then the real ones. Pass -e for only the example, -i for only the input.
    def self.run_file(argv = ARGV)
      run(example: true) unless argv.include?("-i")
      puts unless argv.include?("-i") || argv.include?("-e")
      run(example: false) unless argv.include?("-e")
    end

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
