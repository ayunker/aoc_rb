require "./lib/2025/05"

RSpec.describe "Day 5: Title" do
  let(:day_mod) { Object.const_get(:Day05) }

  context "test input" do
    describe "Part One" do
      it do
        expect(day_mod.part1(true)).to eq 3
      end
    end

    describe "Part Two" do
      it do
        expect(day_mod.part2(true)).to eq 14
      end
    end
  end

  describe "Part One" do
    it do
      expect(day_mod.part1).to eq 744
    end
  end

  describe "Part Two" do
    it do
      expect(day_mod.part2).to eq 347468726696961
    end
  end
end
