class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.545.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.545.0/lightdash-cli-3.545.0-macos-arm64.tar.gz"
      sha256 "55a165468b1335bec251c2756b7e26adb30a812ad6a386a30dfdb799407fe531"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.545.0/lightdash-cli-3.545.0-macos-x64.tar.gz"
      sha256 "5f58e789d31b5439cffe3d3d77a313bc060ae0a075fce934704936bc6eea2a98"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.545.0/lightdash-cli-3.545.0-linux-x64.tar.gz"
    sha256 "a9caa71e7305277096d07cfde91fc3fb283104410e13b3e3d8d479b0fb2e0bae"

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
