class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.449.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.449.4/lightdash-cli-3.449.4-macos-arm64.tar.gz"
      sha256 "3b35adee790210fcd4fb3c972d849b2c0cfa7c978a3ec1b5a708b6830a288538"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.449.4/lightdash-cli-3.449.4-macos-x64.tar.gz"
      sha256 "7aebb8ac0082c22404b1a36e71598f2a882cfa6e2f26557fe786f89566e06adf"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.449.4/lightdash-cli-3.449.4-linux-x64.tar.gz"
    sha256 "4e60904b6bbdf8f4b0be8bdd58f05a56ab42eb572f42cb51131f1ecfee0637e4"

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
