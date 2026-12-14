class AbsCli < Formula
  desc "Command-line interface for Audiobookshelf"
  homepage "https://github.com/thomaslazar/abs-cli"
  version "1.2.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.5/abs-cli-osx-arm64"
      sha256 "8eb00c4a682536947ea566fd64a5a1e48e44ff97041412840e79ae94bf611902"
    else
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.5/abs-cli-osx-x64"
      sha256 "7494a877b0e72ef009fdf63c599692161f531495abfe547e11ee798b2db3975d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.5/abs-cli-linux-arm64"
      sha256 "62812eeb1a2e05fe5109bbecd2bafc39da6a143afe1d1b5ecf636546c683ed18"
    else
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.5/abs-cli-linux-x64"
      sha256 "9f8d11e237feac893889d0a1f022e8a819c698871efda3496d802c488de1a31a"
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
