class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.466.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.466.1/lightdash-cli-3.466.1-macos-arm64.tar.gz"
      sha256 "b2ccc76450bc266f0b565c66b4eb4b9dea50cf03eb25150f1ee1213bbe332cae"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.466.1/lightdash-cli-3.466.1-macos-x64.tar.gz"
      sha256 "e782e8fc5211b387cfc869e392cbebc407300d3b4bd9e0d72bbe2cc5919b76bd"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.466.1/lightdash-cli-3.466.1-linux-x64.tar.gz"
    sha256 "01e52eaced9b3c282acffcc0000c51d761dae736504460a9d3db890c448b0e5c"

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
