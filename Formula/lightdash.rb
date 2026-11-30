class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.463.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.463.0/lightdash-cli-3.463.0-macos-arm64.tar.gz"
      sha256 "56832b9630d26430a68d79825b2ad52f2c8945d0ad154fdca2f5c2193c8b6d8d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.463.0/lightdash-cli-3.463.0-macos-x64.tar.gz"
      sha256 "e9ee038ac58cbc2a25277cf933743afa487878148480d01b9caea83bae3d91ba"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.463.0/lightdash-cli-3.463.0-linux-x64.tar.gz"
    sha256 "49f3739dbaa11a040dec387013056cb72cf7de8517088e3ee28670669b114ae7"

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
