class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.484.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.484.0/lightdash-cli-3.484.0-macos-arm64.tar.gz"
      sha256 "797e9bd59829304baa1e1c1ae46e48714ff25c98f4856147c091ad70d82df758"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.484.0/lightdash-cli-3.484.0-macos-x64.tar.gz"
      sha256 "542e1e8f9021e0715ce2d1852c5083b5c3d7130999289dbe34011e8ebfb109f0"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.484.0/lightdash-cli-3.484.0-linux-x64.tar.gz"
    sha256 "ee01002997af37fb00e09ae20b99ccce86bf50d2d049aa157deb06c5ca9e266f"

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
