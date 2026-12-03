module AoC
  # A 2D grid keyed by Complex numbers (x + y*i). Complex makes
  # direction math trivial: pos + dir, and turning is dir * 1i / dir * -1i.
  # y grows downward, so with that convention `dir * 1i` turns right.
  class Grid
    include Enumerable

    UP, DOWN, LEFT, RIGHT = -1i, 1i, -1, 1
    DIRS4 = [UP, RIGHT, DOWN, LEFT].freeze
    DIRS8 = (DIRS4 + [UP + LEFT, UP + RIGHT, DOWN + LEFT, DOWN + RIGHT]).freeze

    attr_reader :cells, :width, :height

    def self.parse(text)
      cells = {}
      rows = text.lines(chomp: true).reject(&:empty?)
      rows.each_with_index do |row, y|
        row.each_char.with_index { |ch, x| cells[Complex(x, y)] = ch }
      end
      new(cells, rows.first&.size || 0, rows.size)
    end

    def initialize(cells, width, height)
      @cells, @width, @height = cells, width, height
    end

    def [](pos) = cells[key(pos)]
    def []=(pos, val)
      cells[key(pos)] = val
    end

    def include?(pos) = cells.key?(key(pos))
    def each(&) = cells.each(&)
    def find_all_of(ch) = cells.filter_map { |pos, c| pos if c == ch }
    def find_first(ch) = cells.key(ch)

    def neighbors(pos, dirs = DIRS4)
      dirs.map { key(pos) + _1 }.select { include?(_1) }
    end

    # Accept plain Integers (e.g. 0) as positions on the x axis.
    def key(pos) = pos.is_a?(Complex) ? pos : Complex(pos, 0)

    def to_s
      (0...height).map { |y| (0...width).map { |x| cells[Complex(x, y)] }.join }.join("\n")
    end
  end
end
