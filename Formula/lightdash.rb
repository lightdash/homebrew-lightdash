class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.468.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.468.1/lightdash-cli-3.468.1-macos-arm64.tar.gz"
      sha256 "bd51e0b785e45ade49e1cc9aaf6eecf8a480446e6175d5f7851d71c14e8850ff"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.468.1/lightdash-cli-3.468.1-macos-x64.tar.gz"
      sha256 "a0eb52ee821b5ef75d80af5a1c8c6dfeff5f34f2d7396cae0411dec1ec505968"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.468.1/lightdash-cli-3.468.1-linux-x64.tar.gz"
    sha256 "22d2035013a23ddd436e9d69dc128fe82c7fc5317e7159e34955401a097c7484"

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
