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

  def reparse(test = false)
    put = test ? test_input : input
    ops = put.pop
    op_indices = ops.chars.map.with_index do |x, idx|
      (x == "*" || x == "+") ? [x, idx] : nil
    end.compact

    op_indices.map.with_index do |x, idx|
      next_idx = op_indices[idx + 1]&.last
      next_idx = next_idx.nil? ? nil : next_idx - 2
      matter = put.map do |row|
        row[x.last..next_idx].chars
      end

      [x.first, Matrix[*matter]]
    end
  end

  def part1(test = false)
    problems = parsed_input(test)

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
    problems = reparse(test)
    # what = recalc(*problems.first)

    result = problems.map do |operator, mat|
      recalc(operator, mat)
    end.sum

    puts "Grand total: #{result}"
    result
  end

  def recalc(operator, mat)
    op = operator.to_sym
    mat.column_vectors.reverse.map do |v|
      v.reduce(&:<<).to_i
    end.reduce(&op)
  end
end
