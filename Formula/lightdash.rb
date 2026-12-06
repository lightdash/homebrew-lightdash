class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.544.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.544.0/lightdash-cli-3.544.0-macos-arm64.tar.gz"
      sha256 "e9863fd8a5f3930f57209d9b8c8713a800a242c5c1c30bc20dcb03af7e0a07a7"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.544.0/lightdash-cli-3.544.0-macos-x64.tar.gz"
      sha256 "cbf5facb197beab95b73e110da81c45b119e8934d2c7337ee1c1b946248686cb"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.544.0/lightdash-cli-3.544.0-linux-x64.tar.gz"
    sha256 "3ab0d521a2017043ef526084975b17dbebd730a791ae3ed25837f1d2247504d8"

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
