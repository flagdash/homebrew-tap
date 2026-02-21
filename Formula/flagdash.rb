class Flagdash < Formula
  desc "FlagDash TUI — Interactive terminal UI for feature flag management"
  homepage "https://flagdash.io"
  version "0.0.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.4/flagdash-darwin-arm64.tar.gz"
      sha256 "2271d530142bfa23e7a497f329a49a8a1304adcd4c55590f46f8c401d76f9678"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.4/flagdash-darwin-amd64.tar.gz"
      sha256 "c4aea1d9bd117eff0d8661421da3049e445803cc50ac91dd5ca71b8590ee0605"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.4/flagdash-linux-arm64.tar.gz"
      sha256 "df9ce148fd8a6c2e08d4fb464f6cf70e9d0c23d4fe3756efb869ecdfbfcedf56"
    else
      url "https://github.com/flagdash/flagdash-cli/releases/download/cli-v0.0.4/flagdash-linux-amd64.tar.gz"
      sha256 "75028615b979afd798c468eda4ea205ce0e3c23f4446201c77e85dfdfa069dce"
    end
  end

  def install
    bin.install "flagdash"
  end

  test do
    assert_match "flagdash", shell_output("#{bin}/flagdash --version")
  end
end
