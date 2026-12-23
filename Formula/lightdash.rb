class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.561.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.561.0/lightdash-cli-3.561.0-macos-arm64.tar.gz"
      sha256 "8cbb4c277aa23ec5b4241e79255843fcb6668ed4ef68195942f9cec2dd7800d6"
    end
    on_intel do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.561.0/lightdash-cli-3.561.0-macos-x64.tar.gz"
      sha256 "756e7a9cdef6b4c7e922eebaae3e92fb6dfcec80d8b2b3c6cd7f555f83461972"
    end
  end

  on_linux do
    url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.561.0/lightdash-cli-3.561.0-linux-x64.tar.gz"
    sha256 "201808d60dde336276d7ec6624b4a9b98200f21ef0284df50084ae5a913aac4a"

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
