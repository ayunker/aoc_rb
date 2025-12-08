require "pry"
require "matrix"

module Day07
  module_function

  def input
    File.readlines("./input/2025/07.txt", chomp: true)
  end

  def test_input
    File.readlines("./input/2025/07-test.txt", chomp: true)
  end

  def parsed_input(test = false)
    put = test ? test_input : input
    grid = put.map { |row| row.chars }
    Matrix[*grid]
  end

  def part1(test = false)
    grid = parsed_input(test)
    first_s = grid.row_vectors.first.to_a.index("S")
    queue = [[0, first_s]]
    count_splits = 0

    until queue.empty?
      loc = queue.shift
      grid, locations, splitted = propogate(grid, loc)
      locations.each { |l| queue << l unless queue.include?(l) }
      count_splits += 1 if splitted
      # printer(grid)
    end

    puts "Times beam split: #{count_splits}"
    count_splits
  end

  def propogate(grid, location)
    next_spot = [location.first + 1, location.last]

    splitted = false
    locations = []
    case grid[*next_spot]
    when "."
      grid[*next_spot] = "|"
      locations << next_spot
    when "^"
      splitted = true
      grid[next_spot.first, next_spot.last - 1] = "|"
      grid[next_spot.first, next_spot.last + 1] = "|"
      locations << [next_spot.first, next_spot.last - 1]
      locations << [next_spot.first, next_spot.last + 1]
    end

    [grid, locations, splitted]
  end

  def printer(grid)
    grid.row_vectors.each do |row|
      puts row.to_a.join(" ")
      puts "\n"
    end
  end

  def part2(test = false)
    parsed_input(test)
  end
end
