class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.486.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.486.1/lightdash-cli-3.486.1-macos-arm64.tar.gz"
      sha256 "3a5e6b08dfa0a002aca4d71142330fc0b58a5f6929ebc181f36d89eb32be5879"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.486.1/lightdash-cli-3.486.1-macos-x64.tar.gz"
      sha256 "8a35aeb86a009a26a8e894363e9e4b026357a4d1d3674cb06bed5956a2a9f605"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.486.1/lightdash-cli-3.486.1-linux-x64.tar.gz"
    sha256 "cf6d63ba1bb58b25967700499afb1e8c2c4bc68c40852b88caba46055aabe9b1"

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
