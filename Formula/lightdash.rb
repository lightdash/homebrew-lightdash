class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.494.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.494.0/lightdash-cli-3.494.0-macos-arm64.tar.gz"
      sha256 "51fa83f9a7727d386461811c0ff0b0cdea436453a3eb9e957f9e32e619b17973"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.494.0/lightdash-cli-3.494.0-macos-x64.tar.gz"
      sha256 "b91ada77a0c7dcb5aa9ed17955a546cfc2d8573cd443b73b27d861efbcd059fe"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.494.0/lightdash-cli-3.494.0-linux-x64.tar.gz"
    sha256 "c2493dc9bd0a8bf1c9481d07926467ecc60aed50740a141496f71f3d33829057"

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
