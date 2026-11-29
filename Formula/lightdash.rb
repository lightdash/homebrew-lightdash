class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.456.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.456.1/lightdash-cli-3.456.1-macos-arm64.tar.gz"
      sha256 "e6ce48abe48d74996f109217c38b086c71945fba5966fc362f29390f9277ff16"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.456.1/lightdash-cli-3.456.1-macos-x64.tar.gz"
      sha256 "cf4550da78474a1b06ddb0a47716d5d9b71f67c45432b2afa9c39a25ac4f06f0"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.456.1/lightdash-cli-3.456.1-linux-x64.tar.gz"
    sha256 "b99b131502a75ff122271b49e8f9e8856466c889511ac8a4d3a12501cb570291"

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
