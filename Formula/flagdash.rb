class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.0.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.8/flagdash-darwin-arm64.tar.gz"
      sha256 "f82c7cf63427a858066fa8db952403643395ad5d13e147db5c7a1e492360430c"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.8/flagdash-darwin-amd64.tar.gz"
      sha256 "b0c42ff902b84e057ed8991cef1a91d33cdca1431a97b9979ee1cef8889a88d9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.8/flagdash-linux-arm64.tar.gz"
      sha256 "d45dad8cd1b3fbb08e88296c0478c47bfdf2cc69be9682f19f945938f2e34dcb"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.8/flagdash-linux-amd64.tar.gz"
      sha256 "fc4db625cbe65f3d2ef9928cfba486e8a9503a82a90f81c13d55fe2556b63e87"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
