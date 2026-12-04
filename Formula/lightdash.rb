class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.518.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.1/lightdash-cli-3.518.1-macos-arm64.tar.gz"
      sha256 "3ebf5882d38bf3b812d1f25893f819738e45060cc24c03fd72b69e0d6210e401"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.1/lightdash-cli-3.518.1-macos-x64.tar.gz"
      sha256 "fd823ced2d3e58b9ecc2836d1e5e1c0a84ddb5d1fccba4ead041b73d1fc7a228"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.518.1/lightdash-cli-3.518.1-linux-x64.tar.gz"
    sha256 "2192f5b94a43f59fa908d3c03570c861308577f7c32ccfc9d52a3c932b7101a0"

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
