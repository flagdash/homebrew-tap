class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.0.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.12/flagdash-darwin-arm64.tar.gz"
      sha256 "f2804a4f8913425899e8a2dbac27f9f7c2979fea05984b73f4a2d95237c2c865"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.12/flagdash-darwin-amd64.tar.gz"
      sha256 "f0d7ed91477885239cf7e898b9c24051fa7cc8af0e769b14089e75164ca89a1f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.12/flagdash-linux-arm64.tar.gz"
      sha256 "6e0dfe0469bf99e3f106881deae2a42e995911223498b5ee7b2e590fdc31ef6c"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.12/flagdash-linux-amd64.tar.gz"
      sha256 "90500a72c2ca30e912dde53c034eb7eabf7d9f5ffb3c832ab41a56edf0c0ebea"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
