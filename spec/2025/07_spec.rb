require "./lib/2025/07"

RSpec.describe "Day 7: Title" do
  let(:day_mod) { Object.const_get(:Day07) }

  context "test input" do
    describe "Part One" do
      it do
        expect(day_mod.part1(true)).to eq 21
      end
    end

    describe "Part Two" do
      it do
        expect(day_mod.part2(true)).to eq 40
      end
    end
  end

  describe "Part One" do
    it do
      expect(day_mod.part1).to eq 1600
    end
  end

  describe "Part Two" do
    it do
      expect(day_mod.part2).to eq 8632253783011
    end
  end
end
