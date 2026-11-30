class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.457.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.457.1/lightdash-cli-3.457.1-macos-arm64.tar.gz"
      sha256 "5eb57d45d2f3cd24ba6c19d6ae95e06f89337bcff7cf71ad1a68401f6703d956"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.457.1/lightdash-cli-3.457.1-macos-x64.tar.gz"
      sha256 "820f19bfe76f598e304b0f380dc2ec692870086b56cdc6eea94d8ce3d4acd69c"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.457.1/lightdash-cli-3.457.1-linux-x64.tar.gz"
    sha256 "f5d2ee030b91ec4815721d2b43f05fea1b5fbee841d7f8e75b53715a8d949234"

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
