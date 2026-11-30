class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.463.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.463.1/lightdash-cli-3.463.1-macos-arm64.tar.gz"
      sha256 "7d9a2500183947c13090e4b9b24dad3ca7923df7e7820778e9eda031bfe87f4e"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.463.1/lightdash-cli-3.463.1-macos-x64.tar.gz"
      sha256 "bceac11321c0849cd0f6a38d8589814f55e49cb040d73b5a8e57f802ba100f1d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.463.1/lightdash-cli-3.463.1-linux-x64.tar.gz"
    sha256 "c11cc13787c61e66c11ffc0e6bd2fa05101ffc1f4281ce2b6c33c598fe104d2d"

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
