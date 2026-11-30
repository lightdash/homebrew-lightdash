class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.467.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.467.0/lightdash-cli-3.467.0-macos-arm64.tar.gz"
      sha256 "b3db476e3a6a062d9d291ae7fc8f2c6238e9c60aa9f49b4b9052ac13047780cd"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.467.0/lightdash-cli-3.467.0-macos-x64.tar.gz"
      sha256 "0770d06a650230741dec78ce1b72929ab44a029281b4a5f868377626d170bb5d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.467.0/lightdash-cli-3.467.0-linux-x64.tar.gz"
    sha256 "b94baff10b52fa6ee46d5b8ad12235855f6e394b3dfd942c416050ddd02402e5"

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
