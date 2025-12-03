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
      acc = []
      max_joltage(bank, 0, 2, acc)
      acc.map(&:to_s).join("").to_i
    end

    puts "Total output joltage: #{result}"
    result
  end

  def part2(test = false)
    banks = parsed_input(test)

    result = banks.sum do |bank|
      acc = []
      max_joltage(bank, 0, 12, acc)
      acc.map(&:to_s).join("").to_i
    end

    puts "Total output joltage: #{result}"
    result
  end

  def max_joltage(ary, start, digits, acc)
    from_end = (digits - 1 == 0) ? nil : -(digits - 1)

    max = ary[start...from_end].max
    idx = ary[start..].index(max) + start

    acc << max

    max_joltage(ary, idx + 1, digits - 1, acc) if digits > 1
  end
end
