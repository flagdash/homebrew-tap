class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.0.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.13/flagdash-darwin-arm64.tar.gz"
      sha256 "2130192f22131c2731f8bd9f0cf4b2aa3daae23358c851f1dba595d1ab033e50"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.13/flagdash-darwin-amd64.tar.gz"
      sha256 "157d5512cbdc35770e3d0156a28875b7082f73288c1ccb26f12626ca1217930b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.13/flagdash-linux-arm64.tar.gz"
      sha256 "c50e90d7d36b1e10438b88caa20b4cf10f741d723c922d274f346199791d077a"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.13/flagdash-linux-amd64.tar.gz"
      sha256 "84c6500f4a779900136bb07bda0d293b136acda7953b2a75c677739dead83cb0"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
