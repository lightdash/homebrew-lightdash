class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.517.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.517.0/lightdash-cli-3.517.0-macos-arm64.tar.gz"
      sha256 "df8dac4309c2df5cf4bb566f6c439bc1be16a421e1a7c9121e449ca2a43ccd54"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.517.0/lightdash-cli-3.517.0-macos-x64.tar.gz"
      sha256 "a6679b3209d19034c9f87746545b1cb439df9e0ddaa64cbe266ad054ad2b5836"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.517.0/lightdash-cli-3.517.0-linux-x64.tar.gz"
    sha256 "547bf4f90750c70e1e7fb89a2f352c9853464cb8c7f543431810745c1c8b35c9"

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
