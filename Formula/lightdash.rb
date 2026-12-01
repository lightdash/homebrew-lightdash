class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.479.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.479.1/lightdash-cli-3.479.1-macos-arm64.tar.gz"
      sha256 "461d7567c3de17fe0a0feb951d4674f394c92947f86f8afeedf5b7a31decb91b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.479.1/lightdash-cli-3.479.1-macos-x64.tar.gz"
      sha256 "332bfa61cfb2070de247d050882a4d798444f5a4466ffcc2694fad7fac9238f9"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.479.1/lightdash-cli-3.479.1-linux-x64.tar.gz"
    sha256 "aa756dc8e50162d0c08ec6c3819aa05f215c9e0b9225518d679cfccc3e08f357"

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
