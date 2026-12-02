class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.485.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.2/lightdash-cli-3.485.2-macos-arm64.tar.gz"
      sha256 "5aec4719afff64fcc3b36d93fb8bd95a702e146ab87cadb0414df1df34808c0c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.2/lightdash-cli-3.485.2-macos-x64.tar.gz"
      sha256 "39c93af92ea12e752301d4005b36d4d04f07078779ad275a2575eff02ababbdd"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.485.2/lightdash-cli-3.485.2-linux-x64.tar.gz"
    sha256 "21ecc0b14b7f7007c9aaf3998ab4ec291b231b6b0987d91a64259205c82a3de4"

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
