class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.464.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.464.0/lightdash-cli-3.464.0-macos-arm64.tar.gz"
      sha256 "411ab14de016a7f32070efdad497dfa70404b5fda1cbaf195d151b9bc7aea0dc"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.464.0/lightdash-cli-3.464.0-macos-x64.tar.gz"
      sha256 "d98ab21c2442bd01550351f83094f6a18547b03332591c88611281bcf38f3871"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.464.0/lightdash-cli-3.464.0-linux-x64.tar.gz"
    sha256 "b98fea9cfae32fd4a96c2f231d0c1c2fccf33e9728864ba36e4a84a7b5cc10bd"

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
