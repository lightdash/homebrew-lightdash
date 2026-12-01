class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.483.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.483.0/lightdash-cli-3.483.0-macos-arm64.tar.gz"
      sha256 "ced01f9ba35817f3cc38ae473e02182c82b248786eb8beaae40261fdeca96f2d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.483.0/lightdash-cli-3.483.0-macos-x64.tar.gz"
      sha256 "a9c9ec839a0eb236cb28f65850e60ebb822410fd49a114d20168bf889a5dbff1"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.483.0/lightdash-cli-3.483.0-linux-x64.tar.gz"
    sha256 "cc6596be629b87a7a7194311f60b801104fb7f27048b412f17c4bd1dbe8900b6"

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
