class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.499.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.499.0/lightdash-cli-3.499.0-macos-arm64.tar.gz"
      sha256 "880e95c4c7f381e0e41c83decf1b4decb1fcc42e0f645e403c82be638065f73d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.499.0/lightdash-cli-3.499.0-macos-x64.tar.gz"
      sha256 "afd9618cbf236284e074ff5cb5bf9390218543bfb68781cec675799d32a5ba98"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.499.0/lightdash-cli-3.499.0-linux-x64.tar.gz"
    sha256 "4b313dab1afac889a0634c58fc894c9627874ab0238f27fcbcdfd595b2b4644a"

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
