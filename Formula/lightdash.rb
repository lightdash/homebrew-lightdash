class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.481.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.481.0/lightdash-cli-3.481.0-macos-arm64.tar.gz"
      sha256 "8054d42aa0319144c9cd4ddb0323f3c7a866a50c308fce34e6644e68a1c4244d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.481.0/lightdash-cli-3.481.0-macos-x64.tar.gz"
      sha256 "94fe534b66e09e388b8f0722b7d4976ea68710aa9fd44d9b26d5de1363cd07b1"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.481.0/lightdash-cli-3.481.0-linux-x64.tar.gz"
    sha256 "ee057eac89b60d862c1765ed6eb764355e61e27c6c6e59c2a63b4c116b0662fd"

    depends_on arch: :x86_64
  end

  def install
    binary = Dir["lightdash-*"].first
    odie "No lightdash binary found in archive" if binary.nil?
    bin.install binary => "lightdash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lightdash --version")
  end
end
