class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.497.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.497.1/lightdash-cli-3.497.1-macos-arm64.tar.gz"
      sha256 "8a2a46d68842ca2f0660a3f486be15548f99d417d79f0f90f05bd449aa2691f8"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.497.1/lightdash-cli-3.497.1-macos-x64.tar.gz"
      sha256 "d8df0a78621bd58029ebbb964dc1c6b80c51f6505524e1dbdb09b2caef8ea25a"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.497.1/lightdash-cli-3.497.1-linux-x64.tar.gz"
    sha256 "47e37e5d5d63c3247958f45c914976bb4e03b46d988e969a2c510233ff29b365"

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
