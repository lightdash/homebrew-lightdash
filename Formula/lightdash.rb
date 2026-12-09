class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.552.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.552.3/lightdash-cli-3.552.3-macos-arm64.tar.gz"
      sha256 "032dbe50bfb96b8b18b8959df1a1749f5cb4e5422be3c109870a822bce31bca9"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.552.3/lightdash-cli-3.552.3-macos-x64.tar.gz"
      sha256 "1fac8c4aafa8c985a5dd8a9a9163cfa0aa1389e132efa1442e1f3d560ab6f926"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.552.3/lightdash-cli-3.552.3-linux-x64.tar.gz"
    sha256 "c153131a7cfdd61159d39e20f8d8e23fd02e33056bec9a752a0d2aa75c4fb30d"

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
