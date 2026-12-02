class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.493.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.493.0/lightdash-cli-3.493.0-macos-arm64.tar.gz"
      sha256 "d96e4453d6acf6ac6568e670d81fbdea5e771fdad3b42195ce25d1ac797b6ef1"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.493.0/lightdash-cli-3.493.0-macos-x64.tar.gz"
      sha256 "d72f00d5561ff5b3c883a43147779f3178b4fef4acd673f5bbb3d4108496dfdd"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.493.0/lightdash-cli-3.493.0-linux-x64.tar.gz"
    sha256 "35482746fdbd9379ca9758604395c10a29c2674de2a1a1f462896107d1590166"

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
