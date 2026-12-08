class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.4/lightdash-cli-3.550.4-macos-arm64.tar.gz"
      sha256 "9cadc8b6cd22533d1b31d5a0664fea4f77adc50769245902b06c4925cfd141e8"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.4/lightdash-cli-3.550.4-macos-x64.tar.gz"
      sha256 "e1c99cdc921653804f02167200a8ee64f27c52607c5a68886421314dbf433ef0"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.4/lightdash-cli-3.550.4-linux-x64.tar.gz"
    sha256 "4874bcf16af0a1d1ece948fa01aba43c0dd01c4c362219ec79882b4bbe88a5aa"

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
