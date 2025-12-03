require "./lib/2025/03"

RSpec.describe "Day 3: Title" do
  let(:day_mod) { Object.const_get(:Day03) }

  context "test input" do
    describe "Part One" do
      it do
        expect(day_mod.part1(true)).to eq 357
      end
    end

    describe "Part Two" do
      it do
        expect(day_mod.part2(true)).to eq 3121910778619
      end
    end
  end

  describe "Part One" do
    it do
      expect(day_mod.part1).to eq 17301
    end
  end

  describe "Part Two" do
    it do
      expect(day_mod.part2).to eq 172162399742349
    end
  end
end
