class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.502.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.502.1/lightdash-cli-3.502.1-macos-arm64.tar.gz"
      sha256 "27c9095dd88c5489df4153dc215c03c9643db652be70d30e9d25de5ae3ad04dc"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.502.1/lightdash-cli-3.502.1-macos-x64.tar.gz"
      sha256 "56965c0946631def51a89ac4fc0415746f6f5a526e1b9c95743315cfc35e8df1"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.502.1/lightdash-cli-3.502.1-linux-x64.tar.gz"
    sha256 "76f6231804c02e05826a2e6b4a97c52bb08aa464d9fc0a9c71038fe78bd73c15"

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
