class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.530.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.530.0/lightdash-cli-3.530.0-macos-arm64.tar.gz"
      sha256 "d79115588717642a6e639ae350114cbe032fa8b85ad99a5f50385157b4492c04"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.530.0/lightdash-cli-3.530.0-macos-x64.tar.gz"
      sha256 "1baede0aa847763e413103f55938aa7b3163a04019ab05bd12617efe03101b0c"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.530.0/lightdash-cli-3.530.0-linux-x64.tar.gz"
    sha256 "13dfd45ff44d64b31f0c7a5624aa902f8b8473ca6a2f39771a7ee322d90101cb"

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
