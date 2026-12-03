class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.504.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.504.0/lightdash-cli-3.504.0-macos-arm64.tar.gz"
      sha256 "baddb8bd218a2ed0f4488e0a15913603470d1883c40e100f6f6a1459272917d3"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.504.0/lightdash-cli-3.504.0-macos-x64.tar.gz"
      sha256 "85ca83584f239fb6819111bb8c074b5ebd931fe1c7654cad3ab9ebe1cf63b3b5"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.504.0/lightdash-cli-3.504.0-linux-x64.tar.gz"
    sha256 "b8cdf99d28ea5c9df1a1385a7c1ac0b6b6345ea79165c1db12fe4da9669f26ac"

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
