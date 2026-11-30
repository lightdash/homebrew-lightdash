class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.464.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.464.1/lightdash-cli-3.464.1-macos-arm64.tar.gz"
      sha256 "c48695cd613a3da3323b71e3f1ceb46bb601381f60c97bd552eab5d7eab1764b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.464.1/lightdash-cli-3.464.1-macos-x64.tar.gz"
      sha256 "669bed802926b5f4d17a1879692574a3648cec10b6656e9112df4c5543bb3740"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.464.1/lightdash-cli-3.464.1-linux-x64.tar.gz"
    sha256 "0941b20c277afba901bb63c111762f850b5e9eab83065369441c9b1d44e48878"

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
