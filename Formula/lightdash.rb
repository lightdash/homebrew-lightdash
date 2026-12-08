class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.551.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.551.1/lightdash-cli-3.551.1-macos-arm64.tar.gz"
      sha256 "bb290a7c222df9cba9d01569d77076f1978e7cac66ceedf80feec320c920a94d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.551.1/lightdash-cli-3.551.1-macos-x64.tar.gz"
      sha256 "830eca426ea4f20af0d3abe2c7c2b636094bd87e76db3500fe5d93a9ded64bf1"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.551.1/lightdash-cli-3.551.1-linux-x64.tar.gz"
    sha256 "e8ce524e131b5d3f96f032d87a252a2c69c9825ff7c7dc4ceb5703da69051818"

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
