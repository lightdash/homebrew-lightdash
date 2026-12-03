class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.500.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.500.0/lightdash-cli-3.500.0-macos-arm64.tar.gz"
      sha256 "037fa189252a8553e822578f16ecbee7583fa23f2044e9ff455bf2ae6d640f8f"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.500.0/lightdash-cli-3.500.0-macos-x64.tar.gz"
      sha256 "b0aac0c7df462991d92e85077746d6fc3ebb6a73fa1018e516f951da0d10f7ba"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.500.0/lightdash-cli-3.500.0-linux-x64.tar.gz"
    sha256 "dee4ab596cc30a1b4d918bb014c4e24ab0a62e7f81663b0082a0f7d33c3a98ff"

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
