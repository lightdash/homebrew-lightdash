class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.548.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.548.1/lightdash-cli-3.548.1-macos-arm64.tar.gz"
      sha256 "ee5e13027f7f2cda3bd333437c30ecbb3d67436f2336d5609f9850bccaa7ea99"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.548.1/lightdash-cli-3.548.1-macos-x64.tar.gz"
      sha256 "edf81c4debfa902dc2897c0f732823e0d127f7162923fd5c62f19e997dea1aa2"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.548.1/lightdash-cli-3.548.1-linux-x64.tar.gz"
    sha256 "e3b05d31372fef3fa2adb41ea9cb9609c51d14817dd2cb80d1befcdf411e156d"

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
