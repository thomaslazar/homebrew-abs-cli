class AbsCli < Formula
  desc "Command-line interface for Audiobookshelf"
  homepage "https://github.com/thomaslazar/abs-cli"
  version "1.2.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.4/abs-cli-osx-arm64"
      sha256 "bc0294aaf2eefd85d350a10ec01e17b3b228258cd770107d114793edc91700dd"
    else
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.4/abs-cli-osx-x64"
      sha256 "cffeb4f9f4c0e5b774d51f9885c16812f8fa0c47d4d69617e0e2e7faad4b39f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.4/abs-cli-linux-arm64"
      sha256 "d987dc4c5e683703945c1b3de7d9cfe3a1a9ebc32b4cab9ceb65ff1bf4393647"
    else
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.4/abs-cli-linux-x64"
      sha256 "61a349c9f5ceb33770efa576c14c22b03760d7c2d9163c6d5d221e74793026c0"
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
