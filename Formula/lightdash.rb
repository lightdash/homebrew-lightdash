class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.543.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.543.0/lightdash-cli-3.543.0-macos-arm64.tar.gz"
      sha256 "8711e570f70cdd353be61ca1e806157f6636c000c80c8512e0d5d58bfcaef37e"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.543.0/lightdash-cli-3.543.0-macos-x64.tar.gz"
      sha256 "621858566d8e40e9448870214e3a04dcd47b30f3f4b52528c634707f36f0cbfb"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.543.0/lightdash-cli-3.543.0-linux-x64.tar.gz"
    sha256 "2e4263a8d93996d7b944d246289ca4ab9f30e6e22d7705cadbfa121c79f4ebfc"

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
