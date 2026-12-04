class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.522.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.522.0/lightdash-cli-3.522.0-macos-arm64.tar.gz"
      sha256 "5c7504b77492aa5f18bac166dfa63d8048b18ff4b6e7feb480eaa0fb0ad99a82"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.522.0/lightdash-cli-3.522.0-macos-x64.tar.gz"
      sha256 "99bcb2ef44864e9a379f5767c3c10162de47e67373ef7d4ca34870444918f835"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.522.0/lightdash-cli-3.522.0-linux-x64.tar.gz"
    sha256 "e0bb237c1774c32f388ebeeee9a86c02e233b9c0e042d0cf93e4b4b7260ffd32"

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
