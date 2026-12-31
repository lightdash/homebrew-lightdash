class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.564.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.564.0/lightdash-cli-3.564.0-macos-arm64.tar.gz"
      sha256 "cea8bef9d93c0eac6f81fd367aa847567af70cdd41214e646d382539509f352f"
    end
    on_intel do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.564.0/lightdash-cli-3.564.0-macos-x64.tar.gz"
      sha256 "bc11db56ba01c8c56ec7a31cbcf963c7db0691b025acc8373db33a6bdfa93399"
    end
  end

  on_linux do
    url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.564.0/lightdash-cli-3.564.0-linux-x64.tar.gz"
    sha256 "d21ab23e38e5f5d12ba52e6bba28f3297b50cc193f94eb07b0d84c97cadb3d61"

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
