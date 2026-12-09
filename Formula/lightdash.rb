class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.7/lightdash-cli-3.553.7-macos-arm64.tar.gz"
      sha256 "a648d60a6a90ed1fae71aeac55dfae1daf5f9d4e088f8ca426c96ead85349f91"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.7/lightdash-cli-3.553.7-macos-x64.tar.gz"
      sha256 "7e4f0d10d15ea4aed957e58c0fd25bc752f24e92775da798f91ca5aa4b48a0fb"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.7/lightdash-cli-3.553.7-linux-x64.tar.gz"
    sha256 "d190e1cb85653358c31cc14a2c925931524d6e769a239bddc34c7853911fcd85"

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
