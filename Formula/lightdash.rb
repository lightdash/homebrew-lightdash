class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.541.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.541.0/lightdash-cli-3.541.0-macos-arm64.tar.gz"
      sha256 "fe4b23a70c19a32b1cf5f263f3dfe34eea6b240ce3af8ae2bb57ed8076b7e7e2"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.541.0/lightdash-cli-3.541.0-macos-x64.tar.gz"
      sha256 "2781f831c44d373ef07c42d65f862a9829b4625227ebd4826998989d55dae722"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.541.0/lightdash-cli-3.541.0-linux-x64.tar.gz"
    sha256 "166b35f3cac0acf553663d0ab52e037c03c01461bd6b6b24eff08ad8e1119d30"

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
