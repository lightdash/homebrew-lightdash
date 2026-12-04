class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.521.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.521.1/lightdash-cli-3.521.1-macos-arm64.tar.gz"
      sha256 "a0a6761737e30758b33878bddbbcbb7cfa5b9e6767b08cbfda4020645cb6f8e7"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.521.1/lightdash-cli-3.521.1-macos-x64.tar.gz"
      sha256 "d4235d383ed8b1a30fc19e3bc6edbf77c1e4cacd368cd76a186d826af9f8eab8"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.521.1/lightdash-cli-3.521.1-linux-x64.tar.gz"
    sha256 "ddda6204e683b68e7c851ebd63ad981fc5d59885e0051d27f5b1fe3acaff01aa"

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
