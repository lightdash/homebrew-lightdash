class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.490.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.490.1/lightdash-cli-3.490.1-macos-arm64.tar.gz"
      sha256 "424b4e762e9bf776b4c2606d78ba112ce0807155997b33cf1e1a4e5cbb17f779"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.490.1/lightdash-cli-3.490.1-macos-x64.tar.gz"
      sha256 "5d4299ff35aa69ac0a4b1611fffbf5f548b7558314e54dd89cb994074e794a27"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.490.1/lightdash-cli-3.490.1-linux-x64.tar.gz"
    sha256 "737ffe3e6606269a012b89a1ef98ccc7b6216dc9a66cc9e1c9a088c330e0ab5a"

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
