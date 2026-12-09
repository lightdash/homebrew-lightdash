class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.6/lightdash-cli-3.553.6-macos-arm64.tar.gz"
      sha256 "0fb3ef0bffcb3792d0f4e219a427458bbfa28fdb601db7b0dc0cf7a11acfbcc9"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.6/lightdash-cli-3.553.6-macos-x64.tar.gz"
      sha256 "f1dbb69ae3ba00b84f288cc34efbfa86be30a9f2f5d09505b034223fc6644b7d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.6/lightdash-cli-3.553.6-linux-x64.tar.gz"
    sha256 "c2102e8cf01d9c5e82399a8f27d9f7bbc3d178999a6dbb1ae2b03c97b364c94c"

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
