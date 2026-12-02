class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.492.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.492.0/lightdash-cli-3.492.0-macos-arm64.tar.gz"
      sha256 "78a6b353ef31db8291d80bc822680e7c19c1863e902173253249b088290cc8be"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.492.0/lightdash-cli-3.492.0-macos-x64.tar.gz"
      sha256 "39630e5ca77c0bd31320619ef4a94e0bd0942802d0ed91b786a4b5a4ba95382e"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.492.0/lightdash-cli-3.492.0-linux-x64.tar.gz"
    sha256 "3bfdc546183bbbacbaf575f3046dab2c2289a939d35fc85238f177da33ebf473"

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
