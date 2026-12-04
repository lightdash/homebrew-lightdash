class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.527.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.527.0/lightdash-cli-3.527.0-macos-arm64.tar.gz"
      sha256 "56e7b7d010221e98845f451856dba037bcdf244937ed4d81103362f630d829ab"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.527.0/lightdash-cli-3.527.0-macos-x64.tar.gz"
      sha256 "1bce371c900bb10f2bc6b30b9fe07e1143dd3a1df7cbb58b7a297226e6323eff"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.527.0/lightdash-cli-3.527.0-linux-x64.tar.gz"
    sha256 "fc88b3eac3167df5bf54be8b46a5b7033b192849d4dc063538cffde35cf7b535"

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
