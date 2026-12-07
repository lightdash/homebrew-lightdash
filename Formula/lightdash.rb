class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.549.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.549.2/lightdash-cli-3.549.2-macos-arm64.tar.gz"
      sha256 "41de2142a23782859a7bc3098bbe4599bf2e7179a6d6c4158a20437fda03f4f4"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.549.2/lightdash-cli-3.549.2-macos-x64.tar.gz"
      sha256 "00b1a03aa9af1282cbf49e98ff3be106cc9fd2c166d82daa6eb6c31a0698b865"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.549.2/lightdash-cli-3.549.2-linux-x64.tar.gz"
    sha256 "3182acbd63f41fe682e5ee61f72da1daf2d0c204bc4f47e5292ccad5ca4667bc"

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
