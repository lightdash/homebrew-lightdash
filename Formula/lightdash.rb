class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.473.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.473.0/lightdash-cli-3.473.0-macos-arm64.tar.gz"
      sha256 "e9c57c6d6801cdfa7aa4438f04dc51b7ca2fa472eb764e779ae1861e43ec9eb8"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.473.0/lightdash-cli-3.473.0-macos-x64.tar.gz"
      sha256 "e38805dba6e21ffec59d7dd59fcf09ca90d95872e9902e0f70024a7ffa7087c5"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.473.0/lightdash-cli-3.473.0-linux-x64.tar.gz"
    sha256 "18f8a2deb86061a0b275cf74923b715bf55a081a720530bf96f4cdcdb5b12355"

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
