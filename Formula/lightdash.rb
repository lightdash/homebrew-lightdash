class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.536.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.536.0/lightdash-cli-3.536.0-macos-arm64.tar.gz"
      sha256 "d83b2aee22ac808a0e042e32ac3d55c8463572c3b63f3f93bfb0d4c1892127dc"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.536.0/lightdash-cli-3.536.0-macos-x64.tar.gz"
      sha256 "c5feb4fea2a03cb9d9c6f1068396d8e62fb716981097fef778b34189a8d7d8ac"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.536.0/lightdash-cli-3.536.0-linux-x64.tar.gz"
    sha256 "332c50ae97c04b45a1376ae65889015c31c7b91b74f4151b96939b4bf7af55f7"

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
