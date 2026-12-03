class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.509.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.509.0/lightdash-cli-3.509.0-macos-arm64.tar.gz"
      sha256 "e32fcfd267f8b5855fdcbfbb0aa0a5770b227dcb7c8225e2c1317a0ab1ae156b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.509.0/lightdash-cli-3.509.0-macos-x64.tar.gz"
      sha256 "9f9c474b39ef9c6292761f03609c1ea62054fcc64ac343dce8a3275ea304df48"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.509.0/lightdash-cli-3.509.0-linux-x64.tar.gz"
    sha256 "a316e54abb14041b6fcb5b8a08de5cfba7f7e3cf8d26c1283d7d57f202db2eb9"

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
