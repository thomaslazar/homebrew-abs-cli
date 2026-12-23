class AbsCli < Formula
  desc "Command-line interface for Audiobookshelf"
  homepage "https://github.com/thomaslazar/abs-cli"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.3.0/abs-cli-osx-arm64"
      sha256 "7af41c6b645b5c559406ff1190811f2de6ed4534eca5b63bcb9ffdf1253454c2"
    else
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.3.0/abs-cli-osx-x64"
      sha256 "fc19fdf99898645bff3957804719d227265c6ab54ae74a88bd141480edb05dcc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.3.0/abs-cli-linux-arm64"
      sha256 "6c0eb38fe784551957741e65531c969206102b4b5e9567d5a6f5946411df0be4"
    else
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.3.0/abs-cli-linux-x64"
      sha256 "ae4ae108f6c2a570e16f8c7d004a8dd0426f26b80465564112e2d8a467a0830f"
    end
  end

  def install
    binary_name = stable.url.split("/").last
    bin.install binary_name => "abs-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/abs-cli --version")
  end
end
