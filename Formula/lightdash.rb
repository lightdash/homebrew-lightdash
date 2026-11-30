class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.471.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.471.0/lightdash-cli-3.471.0-macos-arm64.tar.gz"
      sha256 "c736895b79a480404d6d96537642674fa23734ec3230b11765a60fdd9f178a64"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.471.0/lightdash-cli-3.471.0-macos-x64.tar.gz"
      sha256 "a4a1cbb60dc5788b3fc96541db0582abbb26bbffed0a6b5e9a3461b5788e5c7b"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.471.0/lightdash-cli-3.471.0-linux-x64.tar.gz"
    sha256 "b2d128784ef5e411709bd7d883732debdad6f878a1f3b6c9c2c7a75ac106fab9"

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
