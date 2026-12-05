class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.535.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.535.0/lightdash-cli-3.535.0-macos-arm64.tar.gz"
      sha256 "7b9776ab50b877c88b9228aa91b87d49e16896e631a253406617a4d27c6bd768"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.535.0/lightdash-cli-3.535.0-macos-x64.tar.gz"
      sha256 "5047774f56d0aecc51cc8f09de2c887224ad53cf809142b3442cf7671fce15a2"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.535.0/lightdash-cli-3.535.0-linux-x64.tar.gz"
    sha256 "da92eb2b615f8d4864a8413ddff5eb59a05760478072e94ad5442f51665b15a6"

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
