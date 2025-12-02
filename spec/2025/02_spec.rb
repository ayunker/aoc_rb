require "./lib/2025/02"

RSpec.describe "Day 2: Title" do
  let(:day_mod) { Object.const_get(:Day02) }

  context "test input" do
    describe "Part One" do
      it do
        expect(day_mod.part1(true)).to eq 1227775554
      end
    end

    describe "Part Two" do
      it do
        expect(day_mod.part2(true)).to eq 4174379265
      end
    end
  end

  describe "Part One" do
    it do
      expect(day_mod.part1).to eq 24157613387
    end
  end

  describe "Part Two" do
    it do
      expect(day_mod.part2).to eq 33832678380
    end
  end
end
