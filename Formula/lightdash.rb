class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.549.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.549.0/lightdash-cli-3.549.0-macos-arm64.tar.gz"
      sha256 "7838bf75b06b5f9c1c09852641211d63b920bfb42b41de6fdeb4bfdf71a395c9"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.549.0/lightdash-cli-3.549.0-macos-x64.tar.gz"
      sha256 "c965d6179757c3ea0742a287a5934dc8a41972501dbd9aee2ca3a7bc3f4754f8"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.549.0/lightdash-cli-3.549.0-linux-x64.tar.gz"
    sha256 "69e405c92242e619bd57a6f531c81231f1c96ae3e7d9a1f4650979f964f0f900"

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
