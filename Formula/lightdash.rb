class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.454.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.454.0/lightdash-cli-3.454.0-macos-arm64.tar.gz"
      sha256 "c22ce1d46baea2f042c4713d74413a4b3667996613e138b9ce9fc498b4960a04"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.454.0/lightdash-cli-3.454.0-macos-x64.tar.gz"
      sha256 "15de7c969144f58a78aa29ef0618fb0a7242dbfa75c00e532fbe8236cc43e0c3"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.454.0/lightdash-cli-3.454.0-linux-x64.tar.gz"
    sha256 "cee265a883d2011fa1c3acb4966b3e1fe1db13d2c2210baa62adf92e20d0cdd1"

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
