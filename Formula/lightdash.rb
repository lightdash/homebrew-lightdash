class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.503.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.503.0/lightdash-cli-3.503.0-macos-arm64.tar.gz"
      sha256 "1100d9e15f17f08d8c347bd6dc482e5b57cdd11b172194844ef052c82abd8d7c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.503.0/lightdash-cli-3.503.0-macos-x64.tar.gz"
      sha256 "b5d376af09d1dc533e99fc54ea3ea32e706dcc59f0c47db2755703e85564c828"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.503.0/lightdash-cli-3.503.0-linux-x64.tar.gz"
    sha256 "f3b1f581ad39651aaa80b2dcad88831d951df46a09e99683f488db9e655bf726"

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
