class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.514.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.514.0/lightdash-cli-3.514.0-macos-arm64.tar.gz"
      sha256 "e70afc73ca9395aefceb55f2e7b13319086744aa390ea6666bc5d3aed24b13e4"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.514.0/lightdash-cli-3.514.0-macos-x64.tar.gz"
      sha256 "4afbd7c98f1ecfc1143a89524b1d4154d0162ef5e931270d3459efa08ece072d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.514.0/lightdash-cli-3.514.0-linux-x64.tar.gz"
    sha256 "1dacfb7ae8f20329973b3270f4388c4e33518734d09307ca5c21e35c2ec9f4e2"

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
