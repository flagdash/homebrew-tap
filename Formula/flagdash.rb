class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.0.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.10/flagdash-darwin-arm64.tar.gz"
      sha256 "a502dd07e460ea3c6fccf17d998dd228cfac83900594b2a66c7c791411f6e3f2"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.10/flagdash-darwin-amd64.tar.gz"
      sha256 "234b29108aa52d055b65c829c38ae8dbbf804bc0e54ac38b504247d6fc76abe2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.10/flagdash-linux-arm64.tar.gz"
      sha256 "aa120df2cc6900bbcc49b8a4db705c4a9210e2a4e4bb8498f8094d41edc88053"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.10/flagdash-linux-amd64.tar.gz"
      sha256 "226237d35e439c4d82d2879401cd40d348c4da528845230e25685cc3d16b2907"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
