class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.478.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.478.0/lightdash-cli-3.478.0-macos-arm64.tar.gz"
      sha256 "8886730f11d957856b435a1da28952dc9c6a7c6fb551c6fcc1084cc0e2ca8667"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.478.0/lightdash-cli-3.478.0-macos-x64.tar.gz"
      sha256 "3828af4178aea486d4e3418bc6ed7c3a7341f3bf24d251b7a2bf7e3e92443dca"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.478.0/lightdash-cli-3.478.0-linux-x64.tar.gz"
    sha256 "7007bba0546fa04849344c456369e160a4ca31b1bb448ab97845831d3433e7d8"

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
