class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.518.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.4/lightdash-cli-3.518.4-macos-arm64.tar.gz"
      sha256 "c685d7c70bd2118f26717d1ed1fcd87ee86a3c3285add1623e9eb99668d00bd3"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.4/lightdash-cli-3.518.4-macos-x64.tar.gz"
      sha256 "d5042eca02517c5d8ce6c0fcfb1029711c54dd2293644244fa641fb0d83f72ee"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.518.4/lightdash-cli-3.518.4-linux-x64.tar.gz"
    sha256 "899e2574296960bb566dda1d88b4120fa723a155c1b57a0a7b6834529ebd2f62"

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
