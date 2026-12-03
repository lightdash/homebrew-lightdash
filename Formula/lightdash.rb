class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.512.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.3/lightdash-cli-3.512.3-macos-arm64.tar.gz"
      sha256 "a529b2e0d8f8770458ec093fe1a18753ed5dfbc0e03bdf5a8a871a2350cd3826"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.3/lightdash-cli-3.512.3-macos-x64.tar.gz"
      sha256 "e3df4b90ad3cf36a4e1a587f2908be4bdf4146bb4cca1b2e5d9b9df1eb7de5d7"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.512.3/lightdash-cli-3.512.3-linux-x64.tar.gz"
    sha256 "95a0023bfb87e0e66a0e36e25ca9c9489bb609c90a32ab7e64b158f909d80658"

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
