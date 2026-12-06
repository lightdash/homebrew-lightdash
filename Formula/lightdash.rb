class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.543.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.543.1/lightdash-cli-3.543.1-macos-arm64.tar.gz"
      sha256 "279f33f60fc759116901d594ca22f7931230d105163cd9cf6b7ec17467cb99ea"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.543.1/lightdash-cli-3.543.1-macos-x64.tar.gz"
      sha256 "2acb6a82cc54cf9ed797a66b94c49431ecca5c70b155ed57f1889250d9d75091"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.543.1/lightdash-cli-3.543.1-linux-x64.tar.gz"
    sha256 "34b3c28f600400940035e41213164ed859245cf2eb5de892d4f9f9a68bf200da"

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
