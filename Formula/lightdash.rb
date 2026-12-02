class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.487.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.487.0/lightdash-cli-3.487.0-macos-arm64.tar.gz"
      sha256 "b3db5f70756bcb217306e8c7d165c6a77d72a91469fa1ff2bdba71d61a372c2b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.487.0/lightdash-cli-3.487.0-macos-x64.tar.gz"
      sha256 "42ebe48caae4222b12be73b650ec6e52077e14939cf73c13755dec33bce6fcb9"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.487.0/lightdash-cli-3.487.0-linux-x64.tar.gz"
    sha256 "a91ccce1d3ff6323d780a0fef87cc1bb4dad9a2a6c2be860b3077a8a53029744"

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
