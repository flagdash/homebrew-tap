class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash/releases/download/cli-v0.1.2/flagdash-darwin-arm64.tar.gz"
      sha256 "affbf984f3f508e5209fcc6eb5d1d212a38bc1e60b660b61bb2619c2726099ab"
    else
      url "https://github.com/flagdash/flagdash/releases/download/cli-v0.1.2/flagdash-darwin-amd64.tar.gz"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash/releases/download/cli-v0.1.2/flagdash-linux-arm64.tar.gz"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    else
      url "https://github.com/flagdash/flagdash/releases/download/cli-v0.1.2/flagdash-linux-amd64.tar.gz"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
