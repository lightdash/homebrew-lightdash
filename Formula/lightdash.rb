class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.466.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.466.0/lightdash-cli-3.466.0-macos-arm64.tar.gz"
      sha256 "44f46841f177bca78c3b9e487e972f55089b0c713b8585a1b167891f8d781f9b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.466.0/lightdash-cli-3.466.0-macos-x64.tar.gz"
      sha256 "e689f104762b13b398c01847646e9b9d9b22248f5b5e288a0b5b55d73c6594e8"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.466.0/lightdash-cli-3.466.0-linux-x64.tar.gz"
    sha256 "1939da08e4f53343f92db0641a1dc379d5c2982a3c6f89e2c57b590a848736f6"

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
