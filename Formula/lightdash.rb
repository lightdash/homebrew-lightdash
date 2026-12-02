class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.488.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.488.1/lightdash-cli-3.488.1-macos-arm64.tar.gz"
      sha256 "a9474a296c7b4663b5aa3a49293fb6b1026f1693e56cc0a8841ced118c453612"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.488.1/lightdash-cli-3.488.1-macos-x64.tar.gz"
      sha256 "ece7dc2b81bf78c00b314f9e665a6175938dc714855567d33ca0e09aed559371"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.488.1/lightdash-cli-3.488.1-linux-x64.tar.gz"
    sha256 "c397827d86b75d04dafe4b1ac726caafb57b564f85a690fff58c5a8f95b19edb"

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
