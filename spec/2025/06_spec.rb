require "./lib/2025/06"

RSpec.describe "Day 6: Title" do
  let(:day_mod) { Object.const_get(:Day06) }

  context "test input" do
    describe "Part One" do
      it do
        expect(day_mod.part1(true)).to eq 4277556
      end
    end

    describe "Part Two" do
      it do
        expect(day_mod.part2(true)).to eq 3263827
      end
    end
  end

  describe "Part One" do
    it do
      expect(day_mod.part1).to eq 5977759036837
    end
  end

  describe "Part Two" do
    it do
      expect(day_mod.part2).to eq 9630000828442
    end
  end
end
