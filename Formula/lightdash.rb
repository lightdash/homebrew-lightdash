class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.449.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.449.3/lightdash-cli-3.449.3-macos-arm64.tar.gz"
      sha256 "c00b3a58c5a3839f00d457a2a3f9c2b197a2d2203e78a45c1922807c296d0f6e"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.449.3/lightdash-cli-3.449.3-macos-x64.tar.gz"
      sha256 "9e1d2520c8e66d76021162731b9ff6c4498accf83815dd2e5974c5fa0295b661"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.449.3/lightdash-cli-3.449.3-linux-x64.tar.gz"
    sha256 "306ac7f09110ff3d9d551da2e23acd07cbcc4321d827156e1654d061a7b607a7"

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
