class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.0/lightdash-cli-3.550.0-macos-arm64.tar.gz"
      sha256 "a5ab557ae792b7f5f439424fcc0d1e55429204a8367a930b295dc67a725e924b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.0/lightdash-cli-3.550.0-macos-x64.tar.gz"
      sha256 "eaa946ae941678d91909a96455abc8ca52cefd9d3c04e4c6ff7e0df4c18d62bb"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.0/lightdash-cli-3.550.0-linux-x64.tar.gz"
    sha256 "509cc8941f258aa487e1db95d6c1e566f8427e0eeb97d643bd9205ab27ee2ff8"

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
