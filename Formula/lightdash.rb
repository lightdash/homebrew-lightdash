class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.463.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.463.2/lightdash-cli-3.463.2-macos-arm64.tar.gz"
      sha256 "633731ebd7aa4ef8f9db00f5b9b53e25ef6dba24839c58bd3838fda91dc0a878"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.463.2/lightdash-cli-3.463.2-macos-x64.tar.gz"
      sha256 "7a1429e1ca8628dfa122ae4b890e4a10145e2d4679b644a001f3664e5ba88940"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.463.2/lightdash-cli-3.463.2-linux-x64.tar.gz"
    sha256 "f9a25ee259d218063c9110c7ba60f32b0eb24a9c9e780fd0768ace533dea976a"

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
