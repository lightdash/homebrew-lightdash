class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.460.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.460.1/lightdash-cli-3.460.1-macos-arm64.tar.gz"
      sha256 "1a27c0e9befb6750205c2e63fdddef171a8c5695c09f4b407d16fdafe85ce233"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.460.1/lightdash-cli-3.460.1-macos-x64.tar.gz"
      sha256 "d7f390adfb40b53d0b24bc3ae8773640a876eca5a9b7388ebcb459dfeb6ce8e8"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.460.1/lightdash-cli-3.460.1-linux-x64.tar.gz"
    sha256 "1441caa423277043c63bab1bc92473ecae1f6bf24f71c204508bf7d3478ea8c2"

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
