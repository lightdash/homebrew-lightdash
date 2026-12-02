class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.493.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.493.1/lightdash-cli-3.493.1-macos-arm64.tar.gz"
      sha256 "81bbb2a9e4ecbab3cde9de781e195ce7adb3394d220726e51bac73a040c492fd"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.493.1/lightdash-cli-3.493.1-macos-x64.tar.gz"
      sha256 "c08a86772befd17fb181b55262bef3254a2ff8a13c9fd9d77ce241247edf0e56"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.493.1/lightdash-cli-3.493.1-linux-x64.tar.gz"
    sha256 "65e574dfd4c3abbb788c5baee500c586e123ccbed1afc06f8c51e30dbeb05501"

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
