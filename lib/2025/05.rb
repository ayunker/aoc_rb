require "pry"

module Day05
  module_function

  def input
    File.readlines("./input/2025/05.txt", chomp: true)
  end

  def test_input
    File.readlines("./input/2025/05-test.txt", chomp: true)
  end

  def parsed_input(test = false)
    put = test ? test_input : input
    splitter = put.index("")
    ranges = put[0..splitter - 1].map do |range|
      range.match(/(\d+)-(\d+)/).captures.map(&:to_i)
    end

    ingredients = put[splitter + 1..].map(&:to_i)
    [ranges, ingredients]
  end

  def part1(test = false)
    ranges, ingredients = parsed_input(test)

    result = ingredients.map do |ingredient|
      (ranges.any? do |range|
        in_range(ingredient, range)
      end) ? 1 : 0
    end

    puts "Total spoiled ingredients: #{result.sum}"
    result.sum
  end

  def in_range(x, range)
    x >= range.first && x <= range.last
  end

  def part2(test = false)
    ranges, * = parsed_input(test)
  end
end
