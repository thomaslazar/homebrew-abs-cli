class AbsCli < Formula
  desc "Command-line interface for Audiobookshelf"
  homepage "https://github.com/thomaslazar/abs-cli"
  version "1.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.3/abs-cli-osx-arm64"
      sha256 "d1723d85415526efb9aecfe62571a08900fcf2b6ff93227bbfad112dda2e57df"
    else
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.3/abs-cli-osx-x64"
      sha256 "4f59c55220484d75dc60738e00d41ea86b59b98346068f3d9288f4f6d883dbee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.3/abs-cli-linux-arm64"
      sha256 "b3ab23cca70957e859f727fa6bd118ad0bf9951aa0063b862192d6b12b909a7a"
    else
      url "https://github.com/thomaslazar/abs-cli/releases/download/v1.2.3/abs-cli-linux-x64"
      sha256 "3c7abfb6a63ea7d0f5a9c953582c4fdd96beabb5b72cf3d4a680d957f214a6d7"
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
