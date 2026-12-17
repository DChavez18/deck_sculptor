# Pulls the visible answer out of a Claude Messages API response.
# Models with extended thinking can put a "thinking" block before the
# "text" block, so the answer is not guaranteed to be at index 0.
module ClaudeResponseText
  def self.extract(parsed_response)
    return nil unless parsed_response.is_a?(Hash)

    blocks = Array(parsed_response["content"])
    text_block = blocks.find { |block| block["type"] == "text" }
    text_block&.dig("text")
  end
end
