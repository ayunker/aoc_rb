require "pry"

module Day03
  module_function

  def input
    File.readlines("./input/2025/03.txt", chomp: true)
  end

  def test_input
    File.readlines("./input/2025/03-test.txt", chomp: true)
  end

  def parsed_input(test = false)
    put = test ? test_input : input
    put.map do |line|
      line.chars.map(&:to_i)
    end
  end

  def part1(test = false)
    banks = parsed_input(test)

    result = banks.sum do |bank|
      max_joltage(bank)
    end

    puts "Total output joltage: #{result}"
    result
  end

  def part2(test = false)
    banks = parsed_input(test)
  end

  def max_joltage(ary)
    max = ary[0...-1].max
    idx = ary.index(max)
    next_max = ary[(idx + 1)..].max
    (max * 10) + next_max
  end
end
