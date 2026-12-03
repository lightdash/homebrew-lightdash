class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.512.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.2/lightdash-cli-3.512.2-macos-arm64.tar.gz"
      sha256 "21979869cb49039f72c3bb81e4ba7caa7664002604d99fde81076b19b627c9e4"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.2/lightdash-cli-3.512.2-macos-x64.tar.gz"
      sha256 "5586d7187a2f8b2425f6bb10ac6d65070b4de58d2f31967149444c02040d41fc"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.512.2/lightdash-cli-3.512.2-linux-x64.tar.gz"
    sha256 "55f0feb4b120db9df287a45c4387b98b5f30b921bbd287cb321bfe4c73ae3b1a"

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
