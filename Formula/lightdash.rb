class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.512.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.4/lightdash-cli-3.512.4-macos-arm64.tar.gz"
      sha256 "1cf23bedc308a7ce9c4f6a1f5f3de876294e46896d6304e9d355af7ea0876bd6"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.4/lightdash-cli-3.512.4-macos-x64.tar.gz"
      sha256 "bdb1956e310b799f479e93339faecaffe03db37206a88ee11730e73c03bb0e63"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.512.4/lightdash-cli-3.512.4-linux-x64.tar.gz"
    sha256 "18bfbc43c60f7654d8f353551a41829c7ad737cd1b0ec362948393c711b331f6"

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
