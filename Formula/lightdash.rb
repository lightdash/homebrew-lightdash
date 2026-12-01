class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.480.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.480.1/lightdash-cli-3.480.1-macos-arm64.tar.gz"
      sha256 "c0f31dd04d9652dc3c270d29903195e999853ccdf06fdfe741a4d3b9d4e5306c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.480.1/lightdash-cli-3.480.1-macos-x64.tar.gz"
      sha256 "511257472865cde043f3f5ee7caf7fca7149495256d86c5eec27aa1133f4ccdb"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.480.1/lightdash-cli-3.480.1-linux-x64.tar.gz"
    sha256 "6468a46ce3dbde3e1493dfae73f3100a4728329ea9bbac48cd8cb07b4edcf17c"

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
