class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.538.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.538.0/lightdash-cli-3.538.0-macos-arm64.tar.gz"
      sha256 "3725bafd1eca32120dd7d42475982c4342430f79b536705da1fc04de5b85e44c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.538.0/lightdash-cli-3.538.0-macos-x64.tar.gz"
      sha256 "55d6fda413aa2b0fb62817e9496913eaa504edbf763736f258698980467544d5"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.538.0/lightdash-cli-3.538.0-linux-x64.tar.gz"
    sha256 "80748bfd816d21217ee069ed2835178cde99f09dab0554e13ce1ae6b5f614480"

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
