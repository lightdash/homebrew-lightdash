class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.534.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.534.0/lightdash-cli-3.534.0-macos-arm64.tar.gz"
      sha256 "004d83a63334b95608f8a7e93d833fcb1978bd21098ce56abd2c997f5be03c5d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.534.0/lightdash-cli-3.534.0-macos-x64.tar.gz"
      sha256 "c6ffac97f2c444c4ccdc2d6138dbb599fcef7337df026870abafd333c79980de"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.534.0/lightdash-cli-3.534.0-linux-x64.tar.gz"
    sha256 "a6ddc30d8815513c02115c013a40f61d0de8b056ccaef5290e5628d9978f8333"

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
