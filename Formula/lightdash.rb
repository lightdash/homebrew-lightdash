class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.547.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.3/lightdash-cli-3.547.3-macos-arm64.tar.gz"
      sha256 "8cc15c9516485d3cd486199dde1d479bcdbe88cf4c3946dc64a4ec218a8744fa"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.3/lightdash-cli-3.547.3-macos-x64.tar.gz"
      sha256 "8097673b69fbdc71b2216386e20301aba4f275739f2f0677699a92a9371779ec"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.547.3/lightdash-cli-3.547.3-linux-x64.tar.gz"
    sha256 "5582f7d0d157dfc3f96266e4b63d18b635f80c1b5eb4893007148c76df122caf"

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
