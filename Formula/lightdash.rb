class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.459.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.459.0/lightdash-cli-3.459.0-macos-arm64.tar.gz"
      sha256 "0c196d23571f97479a21bbf972ce62763c4040b0d0e0424bf804ca36fa4aa4a8"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.459.0/lightdash-cli-3.459.0-macos-x64.tar.gz"
      sha256 "107eba4716f808e65689fa53319b38b54a0d914cef4d35cf0a101ce8f8187ae8"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.459.0/lightdash-cli-3.459.0-linux-x64.tar.gz"
    sha256 "91f3ac2141f196c95c7c1906853f3e4df3198bc90c2291971233c2a9e8e5d2e6"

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
