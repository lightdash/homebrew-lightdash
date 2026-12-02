class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.495.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.495.2/lightdash-cli-3.495.2-macos-arm64.tar.gz"
      sha256 "ccc885036dcbe110c60e360eec202c7c8e38fb5617e6cb073c3c82b4446eb0cd"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.495.2/lightdash-cli-3.495.2-macos-x64.tar.gz"
      sha256 "5314541c4b617eee609973b0514c9f22755a9d091ec8ee6939da71b11d3de162"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.495.2/lightdash-cli-3.495.2-linux-x64.tar.gz"
    sha256 "93897d87c814b11159eed9c154c9ef3379d9fe0f112d7b0751bca66bd001289d"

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
