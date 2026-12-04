class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.518.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.2/lightdash-cli-3.518.2-macos-arm64.tar.gz"
      sha256 "cfe33200b6a0cc445b89c7e98c01f651a9e9839b1dc3fee48b19a238ce1ec5d1"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.2/lightdash-cli-3.518.2-macos-x64.tar.gz"
      sha256 "67eec2e5f1561e4350a30027106f2865296280e06b0b8d5061cd870b83fb50c8"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.518.2/lightdash-cli-3.518.2-linux-x64.tar.gz"
    sha256 "83376eb3740cbf563d1f7a20897d7d13a381f10e6bc965038738b7b6e8cadef9"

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
