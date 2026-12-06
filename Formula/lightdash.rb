class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.543.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.543.2/lightdash-cli-3.543.2-macos-arm64.tar.gz"
      sha256 "48b36b6da01ac3b299168f8943f02ac673482e1c3def4e07aa4dc412ea52ee2d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.543.2/lightdash-cli-3.543.2-macos-x64.tar.gz"
      sha256 "c32b555e0b38a5ac9e0980efc717bd74f8d940e19f0972d7d6c5c4c51efb97d4"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.543.2/lightdash-cli-3.543.2-linux-x64.tar.gz"
    sha256 "89e54051f5d64a6d7fb785dac6d7603b59963f94af853512c499d7e867edbc2c"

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
