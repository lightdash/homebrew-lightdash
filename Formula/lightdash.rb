class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.491.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.491.0/lightdash-cli-3.491.0-macos-arm64.tar.gz"
      sha256 "0c6680b8ec17c6357f2d11a8c308c4df337aa4f5419258be032908fe3ef6a2c6"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.491.0/lightdash-cli-3.491.0-macos-x64.tar.gz"
      sha256 "c0404db34e2e3f0ff055b1186eadf8cd45e0ee7c2ac8e566ab5efc778ccac09e"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.491.0/lightdash-cli-3.491.0-linux-x64.tar.gz"
    sha256 "58346f820bc0846117a0e3ff4fb41efe332f26a7a3880639d164ae45add6617a"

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
