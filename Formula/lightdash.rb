class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.7/lightdash-cli-3.550.7-macos-arm64.tar.gz"
      sha256 "883186da5b9b86573524f6994f6fb38c8ad0cc7d97dd310589398089d71a0a4c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.7/lightdash-cli-3.550.7-macos-x64.tar.gz"
      sha256 "ed918b7f659f7d713d838a0a9a48259ce13b864962b1b9e15b37827d1d21e78d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.7/lightdash-cli-3.550.7-linux-x64.tar.gz"
    sha256 "a1109c42d0568d1a2c7f3b62710ecb9c61e26ea0f605a557dcc0b73311f7bfaa"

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
