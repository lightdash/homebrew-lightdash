class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.2/lightdash-cli-3.553.2-macos-arm64.tar.gz"
      sha256 "eb0bcb83c52a715cb192cae38596f6d7e7d6f76d07bd862f6033f6d9efc1ce26"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.2/lightdash-cli-3.553.2-macos-x64.tar.gz"
      sha256 "aa2e91f20f7bbc5c8137653d2998aeeb181a9c06b8bfb6cafaa1597b3df3759c"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.2/lightdash-cli-3.553.2-linux-x64.tar.gz"
    sha256 "0d6097b570fec02c1cf6f145b67977e87958776ebedd84b18830608472f5cc8a"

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
