require "pry"

module Day01
  module_function

  STARTING_POSITION = 50

  def input
    File.readlines("./input/2025/01.txt", chomp: true)
  end

  def test_input
    File.readlines("./input/2025/01-test.txt", chomp: true)
  end

  def parsed_input(test = false)
    put = test ? test_input : input
    put.map do |p|
      [p[0], p[1..].to_i]
    end
  end

  def part1(test = false)
    directions = parsed_input(test)

    position = STARTING_POSITION

    result = directions.map do |direction, amount|
      position = rotate(direction, position, amount)
      puts "position: #{position} after [#{direction}, #{amount}]"
      position.zero? ? 1 : 0
    end.sum

    puts "result: #{result}"
    result
  end

  def part2(test = false)
    directions = parsed_input(test)

    position = STARTING_POSITION

    result = directions.map do |direction, amount|
      og_position = position
      position = rotate(direction, position, amount)
      puts "position: #{position} after [#{direction}, #{amount}]"
      puts "times around sun: #{times_around_sun(direction, og_position, amount)}"
      times_around_sun(direction, og_position, amount)
    end.sum

    puts "result: #{result}"
    result
  end

  def times_around_sun(direction, start, amount)
    case direction
    when "L"
      what = start - amount
      eh = (what.to_f / 100).floor
      eh -= 1 if what.negative? && what % 100 == 0
      eh += 1 if start == 0
      eh -= 1 if what.zero?
      eh
    when "R"
      ((start + amount) / 100).floor
    end.magnitude
  end

  def rotate(direction, start, amount)
    case direction
    when "L"
      (start - amount) % 100
    when "R"
      (start + amount) % 100
    end
  end
end
