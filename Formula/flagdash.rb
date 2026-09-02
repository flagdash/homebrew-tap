class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.0.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.11/flagdash-darwin-arm64.tar.gz"
      sha256 "cf439edda8afeec302b7c831b9915b78edc0933d411881403e46c025b8b73640"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.11/flagdash-darwin-amd64.tar.gz"
      sha256 "f66c8db88aa13f03016ddec352c0b16e97f3d72f8e1bd59a446725e393b9b0be"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.11/flagdash-linux-arm64.tar.gz"
      sha256 "d24672d9329873656385a5efd6cbf9ffe31070c2a3f37f85728da1bca90451e3"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.11/flagdash-linux-amd64.tar.gz"
      sha256 "771353b80e7df445f13e94b5c7534b6c47ba412f40e8103b74f1ceed03a94a1a"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
