class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.539.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.539.0/lightdash-cli-3.539.0-macos-arm64.tar.gz"
      sha256 "25af81063da28b35946f413a2627de1703af0849844e91eba892e702a0fa01fb"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.539.0/lightdash-cli-3.539.0-macos-x64.tar.gz"
      sha256 "2ba12b1777567ff67357c57d4b117470a543fcf2b18b7ffc553c4cbd90532e15"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.539.0/lightdash-cli-3.539.0-linux-x64.tar.gz"
    sha256 "5a1585290e43a2dba1ca5c935ad29dbc1dae364761303a422ac89d2215c690f9"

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
