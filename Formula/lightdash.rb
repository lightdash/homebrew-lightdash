class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.477.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.477.0/lightdash-cli-3.477.0-macos-arm64.tar.gz"
      sha256 "09a94c259a7bc9e1766a13f67363451c0160ae13c18a2f9afb983580d3fb75bb"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.477.0/lightdash-cli-3.477.0-macos-x64.tar.gz"
      sha256 "45414b09e32180e3738f2c3b19de6503572dfb9346c908121c523892ebf58022"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.477.0/lightdash-cli-3.477.0-linux-x64.tar.gz"
    sha256 "af8913ded128dc70230e5093edea8c78296732b4fad525d9da5cf8d5e21e64c0"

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
