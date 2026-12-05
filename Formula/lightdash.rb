class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.532.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.532.0/lightdash-cli-3.532.0-macos-arm64.tar.gz"
      sha256 "5034dc6077bf8ccc14e5d80bef2e8e687ad1aa9630b9b48d172fe092c59cc6bb"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.532.0/lightdash-cli-3.532.0-macos-x64.tar.gz"
      sha256 "f27b4f2c43343704055da95a19e180aae08a6b39834a05c6eec5dfcfdc7a129b"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.532.0/lightdash-cli-3.532.0-linux-x64.tar.gz"
    sha256 "b7e2d2c6bad34427d6f18e69685be09d5add6b6a84a1d4d1558dd1790dcfb201"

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
