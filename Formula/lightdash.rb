class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.475.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.475.0/lightdash-cli-3.475.0-macos-arm64.tar.gz"
      sha256 "88b88d769e04f8684423e1d5c1ed139dd9d9ac4fc090b5668b151c91077d66ab"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.475.0/lightdash-cli-3.475.0-macos-x64.tar.gz"
      sha256 "1cff01e7aaf9cb2a45806a36fe582af706f8bd17ab12b381172cb625fd6fb93f"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.475.0/lightdash-cli-3.475.0-linux-x64.tar.gz"
    sha256 "380a022c4726a5dde83f2ee2f61a20fdbb7fd5752691e959d0c5d1f87d454d3f"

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
