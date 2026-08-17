class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.0.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.7/flagdash-darwin-arm64.tar.gz"
      sha256 "a934282f06c13cc07177020ebaf763d664dc11af6301ac847530328b1ba0b259"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.7/flagdash-darwin-amd64.tar.gz"
      sha256 "2c9f3ef6d82c5cba98264a44f663038695efc500e907eaac54684f7c1735a8bc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.7/flagdash-linux-arm64.tar.gz"
      sha256 "da8f54ae2e7c4311a2317307b5605bd00f14fb8d719605f70db63b0b037da36b"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.7/flagdash-linux-amd64.tar.gz"
      sha256 "516867cc6124247fa1756afba93ec0d4252962173fc323f5d589c50a2df712e1"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
