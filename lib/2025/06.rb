require "pry"
require "matrix"

module Day06
  module_function

  def input
    File.readlines("./input/2025/06.txt", chomp: true)
  end

  def test_input
    File.readlines("./input/2025/06-test.txt", chomp: true)
  end

  def parsed_input(test = false)
    put = test ? test_input : input
    rows = put.map { |r| r.split(/\s+/).reject { _1 == "" } }
    Matrix[*rows]
  end

  def part1(test = false)
    problems = parsed_input(test)

    # calc(problems.column_vectors.first)

    result = problems.column_vectors.map do |v|
      calc(v)
    end.sum

    puts "Grand total: #{result}"
    result
  end

  def calc(v)
    ary = v.to_a
    operator = ary.pop.to_sym
    nary = ary.map(&:to_i)

    nary.reduce(&operator)
  end

  def part2(test = false)
    parsed_input(test)
  end
end
