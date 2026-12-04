class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.526.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.526.0/lightdash-cli-3.526.0-macos-arm64.tar.gz"
      sha256 "99917b636189a9d00e520dabea088bc5343bfa69c59b2e945002484f1319445e"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.526.0/lightdash-cli-3.526.0-macos-x64.tar.gz"
      sha256 "7b48b623ab955e347f1ab1ddf4527d285f1b22624defcbae0550133b811fc9ef"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.526.0/lightdash-cli-3.526.0-linux-x64.tar.gz"
    sha256 "77865f279af9320caf2e9409b5b24f593296ec6ce6db2328db9084086b319c8f"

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
