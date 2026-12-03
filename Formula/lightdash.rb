class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.510.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.510.0/lightdash-cli-3.510.0-macos-arm64.tar.gz"
      sha256 "627cde00e7bc0e422172dbdff5d1affef758fc013367b351415d8f90c70f9347"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.510.0/lightdash-cli-3.510.0-macos-x64.tar.gz"
      sha256 "c8a46b65db20f5b58bad572b7de393e1843e43f93c5f71ca291bf0c7fb7a77c4"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.510.0/lightdash-cli-3.510.0-linux-x64.tar.gz"
    sha256 "dbb0c3c55c2e3800d9a8c33d88c72e306f257d62ec2acb80ed68202326ae095c"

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
