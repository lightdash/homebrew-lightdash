class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.531.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.531.0/lightdash-cli-3.531.0-macos-arm64.tar.gz"
      sha256 "746e8efb1b887d3157a2609829cf4103b4e8bade2689de750077b262ad136289"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.531.0/lightdash-cli-3.531.0-macos-x64.tar.gz"
      sha256 "3a31cb314694a6a558dab7c92b62c22e29b2ae07aa0c803b8e6ef368a23be522"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.531.0/lightdash-cli-3.531.0-linux-x64.tar.gz"
    sha256 "065fc232135e9b0ea6ba9e4849dd29f5731608c7d64b2eb2122a8d5d2543d33b"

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
