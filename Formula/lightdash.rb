class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.525.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.525.0/lightdash-cli-3.525.0-macos-arm64.tar.gz"
      sha256 "4b6441b7a6473642ea1d0ad9f6b6701093e204f823d1a12868ef9dc1dd480c51"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.525.0/lightdash-cli-3.525.0-macos-x64.tar.gz"
      sha256 "27e376e6027d2a8bf2587e8e0ba206283d317ea876995f627fb5b16254e2697c"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.525.0/lightdash-cli-3.525.0-linux-x64.tar.gz"
    sha256 "df6e4f59097c487b876fbed0ce6733a398e088c0c52d2ce0dc5c68a9aefadf5b"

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
