require "rails_helper"

RSpec.describe ClaudeResponseText do
  describe ".extract" do
    it "returns the text of a lone text block" do
      parsed = { "content" => [ { "type" => "text", "text" => "Hello" } ] }
      expect(described_class.extract(parsed)).to eq("Hello")
    end

    it "skips a leading thinking block and returns the first text block" do
      parsed = {
        "content" => [
          { "type" => "thinking", "thinking" => "", "signature" => "abc" },
          { "type" => "text", "text" => "Visible answer" }
        ]
      }
      expect(described_class.extract(parsed)).to eq("Visible answer")
    end

    it "returns nil when the only block is a thinking block" do
      parsed = { "content" => [ { "type" => "thinking", "thinking" => "", "signature" => "abc" } ] }
      expect(described_class.extract(parsed)).to be_nil
    end

    it "returns nil when content is empty" do
      expect(described_class.extract({ "content" => [] })).to be_nil
    end

    it "returns nil when content is missing" do
      expect(described_class.extract({})).to be_nil
    end

    it "returns nil when the parsed response is not a hash" do
      expect(described_class.extract("upstream error page")).to be_nil
    end
  end
end
