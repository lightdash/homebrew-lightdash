class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.452.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.452.0/lightdash-cli-3.452.0-macos-arm64.tar.gz"
      sha256 "e0b857887abe572a5aecb252d50319dc703ffe4cdaf4b9a769bfbb90b6894b7a"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.452.0/lightdash-cli-3.452.0-macos-x64.tar.gz"
      sha256 "0485f114da9d24b943a5bd79c4c47efe5d92203a5401d6a15f617ba545c3c60e"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.452.0/lightdash-cli-3.452.0-linux-x64.tar.gz"
    sha256 "105899777aaa14ac66bb407749178ef610fe9c4da656036d96add444164da760"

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
