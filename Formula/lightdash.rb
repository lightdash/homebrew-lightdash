class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.485.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.6/lightdash-cli-3.485.6-macos-arm64.tar.gz"
      sha256 "7ac80f540da89511de0a862488f17e3a68fd836ba0652338ae997796929b1b47"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.6/lightdash-cli-3.485.6-macos-x64.tar.gz"
      sha256 "409a6b1a88e21dae08e1f5abedd495031a6f95499a34fcf42f01a6a41ffc4675"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.485.6/lightdash-cli-3.485.6-linux-x64.tar.gz"
    sha256 "61098a50faafc4ff3e99d3f44264463a24322070e5200b52e52b25aae2c3aaeb"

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
