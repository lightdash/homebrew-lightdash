class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.493.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.493.2/lightdash-cli-3.493.2-macos-arm64.tar.gz"
      sha256 "da72856ee9b31d666cb40e7deabb63834ba1b466aeae19e1830b6b4d309d9a4b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.493.2/lightdash-cli-3.493.2-macos-x64.tar.gz"
      sha256 "e989102fd79162c7def8b7024ede9e4068251f9549920b6b1b39d453aef57a11"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.493.2/lightdash-cli-3.493.2-linux-x64.tar.gz"
    sha256 "61943181cfc4e045cfa2409705aa66ac3c0fa54f14849da33b9e91e6cac089ea"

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
