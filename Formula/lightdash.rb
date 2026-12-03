class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.507.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.507.0/lightdash-cli-3.507.0-macos-arm64.tar.gz"
      sha256 "7231cd5856b5cd855f75a720720ad8e8d15fc0087b17b32c521ed88119fc9bca"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.507.0/lightdash-cli-3.507.0-macos-x64.tar.gz"
      sha256 "49323da705686b69ccb923454a031f8e8d158269112b8cb2981896226a78e978"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.507.0/lightdash-cli-3.507.0-linux-x64.tar.gz"
    sha256 "d078f40ec2f1d2c2f6c5c9abfdcad84afd1f5215b242fe1f930d9fcc739df6ab"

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
