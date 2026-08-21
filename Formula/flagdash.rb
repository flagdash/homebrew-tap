class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.0.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.9/flagdash-darwin-arm64.tar.gz"
      sha256 "79e800c3bc7f784844a41a246f986d31b7eed5f9c9559649d570bb6dbd2a962d"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.9/flagdash-darwin-amd64.tar.gz"
      sha256 "597ddf060c0295e036e6cd74fb534bd5c2609fddec8353551307a320d59059e6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.9/flagdash-linux-arm64.tar.gz"
      sha256 "4c95481a55c0f5af18d267124ffb4e27701cba7bf162de9bd021903e9685b312"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.9/flagdash-linux-amd64.tar.gz"
      sha256 "dc6dda82cbdad0798738c9add27b11198d24664cf2cf8c3baa5f281f726f78af"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
