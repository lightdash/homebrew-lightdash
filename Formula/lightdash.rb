class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.490.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.490.0/lightdash-cli-3.490.0-macos-arm64.tar.gz"
      sha256 "a1fc6918aeee6f6ac3ac67946a1720ba7a4bbdd6a6c4319642ed0525736a9436"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.490.0/lightdash-cli-3.490.0-macos-x64.tar.gz"
      sha256 "b1c233fb4713c76eaac282c33c6dc9f57103598f6b87b60893c35b1fc2c7a90c"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.490.0/lightdash-cli-3.490.0-linux-x64.tar.gz"
    sha256 "b9513609bcf1c6c5acc4b2e49f553874bfe7d99b0fe56d6b4b81b7b902912619"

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
