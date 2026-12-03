class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.507.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.507.1/lightdash-cli-3.507.1-macos-arm64.tar.gz"
      sha256 "d2320025560732ef7a52a85b5a31e0b23e00dd4bb011c103db886f7f38b2f5f5"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.507.1/lightdash-cli-3.507.1-macos-x64.tar.gz"
      sha256 "d97b0332a34eed4fbaf5d311181f4752962e34995050faa4f27886d346a416bf"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.507.1/lightdash-cli-3.507.1-linux-x64.tar.gz"
    sha256 "6e63c3e43e95ab35c65ef3ba5853e65e4da97296b2830b682d59bb4c2255321a"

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
