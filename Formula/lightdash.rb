class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.542.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.542.0/lightdash-cli-3.542.0-macos-arm64.tar.gz"
      sha256 "1aeb389a1fc4e237e07d0c2ed812539f509796ff687c12f7e448145c30f8620e"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.542.0/lightdash-cli-3.542.0-macos-x64.tar.gz"
      sha256 "38ce596f9b5bfef989b1ec6b10d2ec1a86dda5dc177f60017731648a68dac9be"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.542.0/lightdash-cli-3.542.0-linux-x64.tar.gz"
    sha256 "9b901e3c610fee42998921b3b9c897678aa1a3581299d562b93d01a0565b1272"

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
