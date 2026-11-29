class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.453.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.453.0/lightdash-cli-3.453.0-macos-arm64.tar.gz"
      sha256 "64b9c9aad392581d877a2a6721396b4ac4eb19b9fb1b518887d023f5f0d887a3"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.453.0/lightdash-cli-3.453.0-macos-x64.tar.gz"
      sha256 "0b93587bd813728d4dacfc1b2180a41404c0f2fca2cf15bb5fef3d518f39958d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.453.0/lightdash-cli-3.453.0-linux-x64.tar.gz"
    sha256 "92783de0603e6d7706aff26f750624d43813ebfd95c36c6be689cc86da423496"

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
