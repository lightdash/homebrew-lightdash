class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.486.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.486.0/lightdash-cli-3.486.0-macos-arm64.tar.gz"
      sha256 "6ee93a60db61831edcb3248f17190c2cbdb1e10a8bb8f10370c8f132647a20c2"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.486.0/lightdash-cli-3.486.0-macos-x64.tar.gz"
      sha256 "e791e4e27420ef9504fc49a51ce047d766b023096e0831ad9f0bbd4d34fa84e6"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.486.0/lightdash-cli-3.486.0-linux-x64.tar.gz"
    sha256 "451e24a6a2d305ab3ab5abaac8ac60105a08cfe916c3abe844eabe013269f1d6"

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
