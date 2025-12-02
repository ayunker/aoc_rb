require "pry"

module Day02
  module_function

  def input
    File.readlines("./input/2025/02.txt", chomp: true)
  end

  def test_input
    File.readlines("./input/2025/02-test.txt", chomp: true)
  end

  def parsed_input(test = false)
    put = test ? test_input : input
    put.first.split(",").map do |p|
      matches = p.match(/(\d+)-(\d+)/)
      [matches[1].to_i, matches[2].to_i]
    end
  end

  def part1(test = false)
    ranges = parsed_input(test)

    invalids = []

    ranges.each do |range|
      (range.first..range.last).each do |x|
        digits = x.digits
        halfway = digits.length / 2

        if digits.length.even?
          invalids << x if digits[0..(halfway - 1)] == digits[halfway..]
        end
      end
    end

    result = invalids.sum
    puts "sum of invalid ids: #{result}"
    result
  end

  # TODO: this can definitely be optimized
  def part2(test = false)
    ranges = parsed_input(test)

    invalids = Set.new

    ranges.each do |range|
      (range.first..range.last).each do |x|
        digits = x.digits
        halfway = digits.length / 2

        (1..halfway).each do |i|
          invalids << x if digits.each_slice(i).uniq.compact.count == 1
        end
      end
    end

    result = invalids.sum
    puts "sum of invalid ids: #{result}"
    result
  end
end
