class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.551.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.551.0/lightdash-cli-3.551.0-macos-arm64.tar.gz"
      sha256 "ed8075ad971872dd84a6f8a76243165a308142e636dc58bf8bc347dfbf309678"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.551.0/lightdash-cli-3.551.0-macos-x64.tar.gz"
      sha256 "102f608b9fc113c9d8cfe9be46c09caf2a49a58d20a01ebd01d314f6d5fc50e5"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.551.0/lightdash-cli-3.551.0-linux-x64.tar.gz"
    sha256 "a8e19d0751a128858f8a1c224f0340a6d46ee2bcfd4c16d48cb8a79aa760367e"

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
