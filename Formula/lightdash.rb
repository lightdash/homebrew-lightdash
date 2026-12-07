class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.547.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.1/lightdash-cli-3.547.1-macos-arm64.tar.gz"
      sha256 "76422cb6bdbf759b270f1a49d16535d9303e99da4be2a9cd97a7a9f107d5b2bd"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.1/lightdash-cli-3.547.1-macos-x64.tar.gz"
      sha256 "fc933a72f256206febcdcc82fd908dd02141bb1b277e9200382bc5a5dc2f5c68"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.547.1/lightdash-cli-3.547.1-linux-x64.tar.gz"
    sha256 "e85a3f13233e6981b042957eb8558276ed370fdbbd77bd11ff1ae43e70b6e3ca"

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
