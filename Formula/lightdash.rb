class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.461.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.461.0/lightdash-cli-3.461.0-macos-arm64.tar.gz"
      sha256 "cff333c916623f9254124037619a02ee853d951c15c19578b8faf6e18a551180"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.461.0/lightdash-cli-3.461.0-macos-x64.tar.gz"
      sha256 "cae7ee1c24bc6b9124eb8ee4f4f5fe63cc26d5d73ee88f04292a90617195c78e"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.461.0/lightdash-cli-3.461.0-linux-x64.tar.gz"
    sha256 "627ac8a4d9002a0ac7945f9cbaf641421b92221ae29ce450d94fedde63f450c1"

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
