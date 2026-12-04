class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.517.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.517.1/lightdash-cli-3.517.1-macos-arm64.tar.gz"
      sha256 "c0469ee5efab244d888bef9147598b1dbcd24bb70f0bd5849d50acd823822b8b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.517.1/lightdash-cli-3.517.1-macos-x64.tar.gz"
      sha256 "341aa45be93d8a158e33266db93ceb01e0dd12645c0c9968993228b0d27fa31b"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.517.1/lightdash-cli-3.517.1-linux-x64.tar.gz"
    sha256 "fbc6c474f2a3e4381df43814e7e8ea52a8cb88bfff7eacb9e33f61d70d7b4740"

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
