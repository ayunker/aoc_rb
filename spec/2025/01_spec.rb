require "./lib/2025/01"

RSpec.describe "Day 1: Title" do
  let(:day_mod) { Object.const_get(:Day01) }

  context "test input" do
    describe "Part One" do
      it do
        expect(day_mod.part1(true)).to eq 3
      end
    end

    describe "Part Two" do
      it do
        expect(day_mod.part2(true)).to eq 6
      end
    end
  end

  describe "Part One" do
    it do
      expect(day_mod.part1).to eq 982
    end
  end

  describe "Part Two" do
    it do
      expect(day_mod.part2).to eq 6106
    end
  end
end
