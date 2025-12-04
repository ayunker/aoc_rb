require "pry"
require "matrix"

module Day04
  module_function

  def input
    File.readlines("./input/2025/04.txt", chomp: true)
  end

  def test_input
    File.readlines("./input/2025/04-test.txt", chomp: true)
  end

  def parsed_input(test = false)
    put = test ? test_input : input
    mapped = put.map do |p|
      p.chars.map { (_1 == "@") ? 1 : 0 }.push(0).unshift(0)
    end
    matter = Matrix[*mapped]

    zero_row = Matrix[[0] * matter.column_count]

    matter = matter.vstack(zero_row)
    zero_row.vstack(matter)
  end

  def part1(test = false)
    grid = parsed_input(test)

    # calc_access(grid, 1, 3, 0)

    acc = 0
    (1..grid.column_count - 2).each do |x|
      (1..grid.column_count - 2).each do |y|
        acc += calc_access(grid, x, y, acc)
      end
    end

    puts "Total number of rolls: #{acc}"
    acc
  end

  def calc_access(grid, x, y, acc)
    return 0 unless grid[x, y] == 1
    minor = grid.minor(x - 1, 3, y - 1, 3)
    (minor.to_a.map(&:sum).sum - 1 < 4) ? 1 : 0
  end

  def part2(test = false)
    parsed_input(test)
  end
end
