class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.509.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.509.2/lightdash-cli-3.509.2-macos-arm64.tar.gz"
      sha256 "31da66a8883b33b8cd422b4f8bb65cc14c3a34fa4b198fbe66461e15ac2d7a15"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.509.2/lightdash-cli-3.509.2-macos-x64.tar.gz"
      sha256 "0861a7603e18f0c17e62b16a3d36fb34e2bfdebe846db78cbb649fdab65e2135"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.509.2/lightdash-cli-3.509.2-linux-x64.tar.gz"
    sha256 "ebe1e431fa0a3399d5eb39458905c2f3ff54dd7e7be0b3492ae5226d446596f8"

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
