class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.5/lightdash-cli-3.550.5-macos-arm64.tar.gz"
      sha256 "6c5e3a2e4b80ac82d8324d1deeb4aaf44abe945f8c0063c649c6551c9f4f3dad"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.5/lightdash-cli-3.550.5-macos-x64.tar.gz"
      sha256 "41cd5fcbdc6a7a0d8e58676e9273fcf90e04c0d86a326802c0ab97ae62332b65"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.5/lightdash-cli-3.550.5-linux-x64.tar.gz"
    sha256 "e75d27c8b68a31750b8511a6a8ad455999614750d0c2d0072890b8b2e9ee0e06"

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
