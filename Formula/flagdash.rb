class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.0.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.6/flagdash-darwin-arm64.tar.gz"
      sha256 "063e4009f1135f306f5939f29ca56eb1ead1f582619838203cf01f8bac8d92e8"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.6/flagdash-darwin-amd64.tar.gz"
      sha256 "1fd2362e93be1b7d0cf85b9893a84a9dc018da37a09092dd5d0ac03cfe0a9239"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.6/flagdash-linux-arm64.tar.gz"
      sha256 "9c143b60a3d943a5ac4b7cabd6afe269709df8f9fc27d8572f4da4377e8b2f8b"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.6/flagdash-linux-amd64.tar.gz"
      sha256 "f9298ee5c306f4ae443ea6c8555931d285324a2a8522a680b1480fd0989c76d9"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
