class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.537.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.537.0/lightdash-cli-3.537.0-macos-arm64.tar.gz"
      sha256 "0b2da7a0f82f1a004bd81cae504ed4cf6efbd2f5be0c0919df90ef8271f8731f"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.537.0/lightdash-cli-3.537.0-macos-x64.tar.gz"
      sha256 "8d0bc4fc3ec5c638d44f1a4a88e03439dc219b2fa7af646b57396fde4a1a7226"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.537.0/lightdash-cli-3.537.0-linux-x64.tar.gz"
    sha256 "1a631b3e5cd82b944a526280c7e36f50351217e01a17589d0b97353dba11f0e0"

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
