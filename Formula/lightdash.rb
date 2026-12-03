class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.509.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.509.1/lightdash-cli-3.509.1-macos-arm64.tar.gz"
      sha256 "d2142bc6b1475ee590cb140a10f893f9bf33ad84dde3dd0e4a27a88beff6866a"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.509.1/lightdash-cli-3.509.1-macos-x64.tar.gz"
      sha256 "246a4af79bfaa2c01e9e7a07dc87bc045ca2ff536276c1561aa69a3af632012b"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.509.1/lightdash-cli-3.509.1-linux-x64.tar.gz"
    sha256 "a7bc3465dfce7ee8ab8db5c0f7fc4c32138d9006e2af92ac28cff5671d25d2c5"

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
