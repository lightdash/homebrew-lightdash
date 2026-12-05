class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.535.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.535.1/lightdash-cli-3.535.1-macos-arm64.tar.gz"
      sha256 "c8527e7b7a37d8f33778b820e336c7f62357ce406ca04d5b73372c26b27cb6a3"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.535.1/lightdash-cli-3.535.1-macos-x64.tar.gz"
      sha256 "f8250caf4c9fab67388c7a251c0a7e992534d7da0881d1d2e8fb260aa648dbee"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.535.1/lightdash-cli-3.535.1-linux-x64.tar.gz"
    sha256 "1ac35f2601bfd885420dcf21fbe69427001d3fcf186758e5bc3922ad4845a6fb"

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
