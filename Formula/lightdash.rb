class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.455.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.455.0/lightdash-cli-3.455.0-macos-arm64.tar.gz"
      sha256 "a007693a709e4322370868df4d3c075db299915eb64b80b44946663e58c15ddb"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.455.0/lightdash-cli-3.455.0-macos-x64.tar.gz"
      sha256 "79a55c3f01ac9b186ef4292dce6283dbf3b4a327e8c68d8e8604f389020cbf37"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.455.0/lightdash-cli-3.455.0-linux-x64.tar.gz"
    sha256 "f10e1c0a2b27dfba054cfea3ce1cc126cf507bbabe426a839f1a99ea304bbe50"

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
