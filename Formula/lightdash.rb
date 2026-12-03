class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.506.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.506.0/lightdash-cli-3.506.0-macos-arm64.tar.gz"
      sha256 "ed649c9453c1ce6ee776c150656484c9fc91a464427c179a1fe74b1679e1ac4b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.506.0/lightdash-cli-3.506.0-macos-x64.tar.gz"
      sha256 "7ada0266430ac817a5d853931b1914c3124be63d83c47a7eb3cfb18f6585dd02"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.506.0/lightdash-cli-3.506.0-linux-x64.tar.gz"
    sha256 "ca43a1d0183f1cfe815edbec90473373d6166a719c4442a4ea3834d553ee8db1"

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
