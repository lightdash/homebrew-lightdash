class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.485.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.5/lightdash-cli-3.485.5-macos-arm64.tar.gz"
      sha256 "38f10dde8d5e10419abf9e745119066df554740eddd2cb757d9d17cea815ad61"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.5/lightdash-cli-3.485.5-macos-x64.tar.gz"
      sha256 "fa15982c050dbc1030945b4a1fce085b09de6ab273fdb15cb791e55a00bdb346"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.485.5/lightdash-cli-3.485.5-linux-x64.tar.gz"
    sha256 "390548a0e4ac7a56c0b5350bf5bf9342313c95d2d4ca8d0c50e76db263cd3a9d"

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
