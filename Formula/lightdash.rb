class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.496.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.496.0/lightdash-cli-3.496.0-macos-arm64.tar.gz"
      sha256 "483fdf4e0c4167b5a075570cbc4f38be21950192f5d133b99c3d9794d4fb8a26"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.496.0/lightdash-cli-3.496.0-macos-x64.tar.gz"
      sha256 "c089df384e06bd85edc5a69f385a8389166a036c6e703497116ae5c1db7a6ab3"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.496.0/lightdash-cli-3.496.0-linux-x64.tar.gz"
    sha256 "da500df07d242918e15de7f0330c1d2198d44aaaa8b707d6e602c76942f3f18c"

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
