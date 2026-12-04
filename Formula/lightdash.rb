class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.523.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.523.0/lightdash-cli-3.523.0-macos-arm64.tar.gz"
      sha256 "03cfc3616e2da8ffa0d3dd2de4091dbc32fbe9f6260564da07cd584d9921c29b"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.523.0/lightdash-cli-3.523.0-macos-x64.tar.gz"
      sha256 "64359d2117e1726c7e7117e003ac6fd3ba5070d3278ff55bf2dd3c1837b5d956"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.523.0/lightdash-cli-3.523.0-linux-x64.tar.gz"
    sha256 "338a348ef39f278c1ab16df0e11479f44b56cdff70d80371feb7bcfd059e6fef"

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
