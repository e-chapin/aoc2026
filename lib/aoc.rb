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
    def self.input_path(example: false, part: 1)
      example ? example_path(part) : File.join(AoC.day_dir(day), "input.txt")
    end

    # example2.txt when part 2 has its own example, otherwise example1.txt.
    def self.example_path(part)
      own = File.join(AoC.day_dir(day), "example#{part}.txt")
      return own if part == 1 || present?(own)

      example_path(1)
    end

    def self.example_input(part) = read(example_path(part))

    def self.read(path) = File.exist?(path) ? File.read(path) : ""
    def self.present?(path) = !read(path).strip.empty?

    # Prints both parts (or just `only`) with timings. Parts can read different
    # files (example1/example2), so each gets the solver for its own file.
    # Returns false if no part had a non-empty file to run against.
    def self.run(example: false, only: nil)
      puts "Day #{day}#{' (example)' if example}"
      solvers = {}
      ran = false
      [1, 2].each do |n|
        next if only && only != n

        path = input_path(example:, part: n)
        next puts("  Part #{n}: #{File.basename(path)} is empty") unless present?(path)

        solver = solvers[path] ||= new(read(path), example:)
        result = nil
        secs = Benchmark.realtime { result = solver.public_send(:"part#{n}") }
        printf("  Part %d: %-20s (%.1f ms)\n", n, result.inspect, secs * 1000)
        ran = true
      end
      ran
    end

    # Used when a solution file is run directly: shows the example results,
    # then the real ones. Pass -e for only the example, -i for only the input.
    def self.run_file(argv = ARGV)
      run(example: true) unless argv.include?("-i")
      puts unless argv.include?("-i") || argv.include?("-e")
      run(example: false) unless argv.include?("-e")
    end

    # Takes `example:` without each day's `initialize(input)` having to accept
    # it: the flag is set before `initialize` runs, so `debug` works in there too.
    def self.new(input, example: false)
      solver = allocate
      solver.instance_variable_set(:@example, example)
      solver.send(:initialize, input)
      solver
    end

    def initialize(input)
      @input = input
    end

    def example? = @example

    def part1 = nil
    def part2 = nil

    # Like `pp`, but only prints when running on an example, so debug output
    # doesn't flood the real-input run. Returns its argument, so it can wrap
    # an expression in place: `groups = debug(chars.group_by { ... })`.
    def debug(*values)
      return pp(*values) if example?

      values.size <= 1 ? values.first : values
    end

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
