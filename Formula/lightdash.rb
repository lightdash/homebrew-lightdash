class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.547.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.5/lightdash-cli-3.547.5-macos-arm64.tar.gz"
      sha256 "ee1ef65d8b4388038afa75084f51478dc5c25b72385cdbf8039af7b83add90ab"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.5/lightdash-cli-3.547.5-macos-x64.tar.gz"
      sha256 "df8d0e02fc2cb3b6fdb2f133e5746c3ea342bddf5802a0a2d426f4700e20162d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.547.5/lightdash-cli-3.547.5-linux-x64.tar.gz"
    sha256 "e8a1eec8a819331b3030c4a9af3a8acfaa7f035bc7724fb9dab0eec784d08c0e"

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
