class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.513.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.513.0/lightdash-cli-3.513.0-macos-arm64.tar.gz"
      sha256 "e4e713f2a41041504c515addd9034fca572d4be5cf62e977d9f07f8533d0d0ad"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.513.0/lightdash-cli-3.513.0-macos-x64.tar.gz"
      sha256 "526a327039ef15d2eb3b7e0c97b1f3c64b86cbfa2ce875f43fa99379bd5d7279"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.513.0/lightdash-cli-3.513.0-linux-x64.tar.gz"
    sha256 "8c540fe697717ee1ff8ac800f44ff1db9251a26426d82b298cda0b97c992df0b"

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
