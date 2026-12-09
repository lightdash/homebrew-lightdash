class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.552.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.552.1/lightdash-cli-3.552.1-macos-arm64.tar.gz"
      sha256 "d8a55f6a46435f2860ac1db788bd31fc48d345eb938a02bbd9b51218e854a103"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.552.1/lightdash-cli-3.552.1-macos-x64.tar.gz"
      sha256 "1404b8417e1f959c6010f0b2d0dd50a63ebc649c4afafe56de37c1884163c787"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.552.1/lightdash-cli-3.552.1-linux-x64.tar.gz"
    sha256 "3c86bfece88f8df65171e93e74be3dd69705eefb3929a464fe4009258f167a63"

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
