class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.468.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.468.0/lightdash-cli-3.468.0-macos-arm64.tar.gz"
      sha256 "588ce47b4a8a470d3a2f207d2240e59255e2a1709e1e57082cfd1d1638bfd2c7"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.468.0/lightdash-cli-3.468.0-macos-x64.tar.gz"
      sha256 "a1d3e106c9c82bbbb161bacd7533bbaf0332ef391b4128fa5b8de6d499d8d37d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.468.0/lightdash-cli-3.468.0-linux-x64.tar.gz"
    sha256 "dc7cab31bf1527513d1cd609db6a5e00d5c3fd8b79da6f4629bb2d0ce1a9dc63"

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
