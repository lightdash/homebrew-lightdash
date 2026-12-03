class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.505.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.505.1/lightdash-cli-3.505.1-macos-arm64.tar.gz"
      sha256 "ee7361e31fcb090eba72d332394e648798e4ec80d9b9d2ea2b3df29c46405f24"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.505.1/lightdash-cli-3.505.1-macos-x64.tar.gz"
      sha256 "f1a3cc40c198ae3c6b624f1e3eb4272e19f1ed72eddc377256078ba020a28b5d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.505.1/lightdash-cli-3.505.1-linux-x64.tar.gz"
    sha256 "7afd6c756492b02df00a3edbaaf30fa01273481f90dd2b03e5f5e15db616bb87"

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
