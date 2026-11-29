class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.449.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.449.6/lightdash-cli-3.449.6-macos-arm64.tar.gz"
      sha256 "312ae23ad2ead9698a9a4f7ead1e9605f5fba79a0bea43d0eeda0668cd919583"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.449.6/lightdash-cli-3.449.6-macos-x64.tar.gz"
      sha256 "f498f69bb663b8a3f3a9f5bcb6ea8826e458300d734c33b7c865d10df9236824"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.449.6/lightdash-cli-3.449.6-linux-x64.tar.gz"
    sha256 "52a4ba5d273be001cf20e51478505908c5091f6b5e526cc71d7c783db05e957a"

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
