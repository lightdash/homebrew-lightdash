class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.451.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.451.0/lightdash-cli-3.451.0-macos-arm64.tar.gz"
      sha256 "33fe0c8996c24c7a367b07767f1afc742fbfdf7b40a586401e7d457f6e4dea49"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.451.0/lightdash-cli-3.451.0-macos-x64.tar.gz"
      sha256 "a7bff594583faf389a9582c8b00098a77758196685911357abee5451cd62bfaa"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.451.0/lightdash-cli-3.451.0-linux-x64.tar.gz"
    sha256 "493cdf81423689baa0f6a94639b0f0f0ec64ef4454a365aff74ba58a1b0f3b25"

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
