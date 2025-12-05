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

    puts "Total fresh ingredients: #{result.sum}"
    result.sum
  end

  def in_range(x, range)
    x >= range.first && x <= range.last
  end

  # 344406367071476 - too low
  def part2(test = false)
    ranges, * = parsed_input(test)

    ranges = ranges.map do |start, fin|
      Range.new(start, fin)
    end

    sorted_ranges = ranges.sort_by(&:first)
    reduced, * = reducer(sorted_ranges)

    result = reduced.sum { _1.size }

    puts "Total fresh ingredient ids: #{result}"
    result
  end

  def reducer(ranges)
    acc = [ranges.shift]
    ranges.each do |r|
      overlapper = acc.detect { |a| a.overlap?(r) }
      if overlapper
        idx = acc.index(overlapper)
        min = [overlapper.min, r.min].min
        max = [overlapper.max, r.max].max
        new_range = Range.new(min, max)
        acc[idx] = new_range
      else
        acc << r
      end
    end

    [acc, acc.count]
  end
end
