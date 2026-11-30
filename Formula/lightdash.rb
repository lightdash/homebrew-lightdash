class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.461.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.461.1/lightdash-cli-3.461.1-macos-arm64.tar.gz"
      sha256 "8899dc388e5721dcef557d2a0f7a18a1fcade76acf71e3d71ebaca83a5052210"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.461.1/lightdash-cli-3.461.1-macos-x64.tar.gz"
      sha256 "1cefbf329aab62b1e939184d21a4f34e4b90d664b2f0663c79a390d9ef3d0a57"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.461.1/lightdash-cli-3.461.1-linux-x64.tar.gz"
    sha256 "3db7d00340d189bf54134c4adae771bea842ecf37f7410a53785e20273378c05"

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
