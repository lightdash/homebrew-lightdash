class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.501.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.501.1/lightdash-cli-3.501.1-macos-arm64.tar.gz"
      sha256 "c838a1a18b5a9fe77beff6b35ac4f61051484a6d2333b586166d5bcbad942ad6"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.501.1/lightdash-cli-3.501.1-macos-x64.tar.gz"
      sha256 "c6ffa87b360721ef2bacf65463355f5b7087f1c48b754a279d4820c0dab306a0"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.501.1/lightdash-cli-3.501.1-linux-x64.tar.gz"
    sha256 "afb917805828ede68ed2d8b2063d4ae23bef115486100407443308b1fb1df02f"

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
