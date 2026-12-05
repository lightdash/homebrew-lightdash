class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.531.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.531.1/lightdash-cli-3.531.1-macos-arm64.tar.gz"
      sha256 "af882651a44c089fd93c142d02f70e08956742335ef0eae6cf438869dcfa64d2"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.531.1/lightdash-cli-3.531.1-macos-x64.tar.gz"
      sha256 "0a0c056ccce01112cb69370b93ff1a2d4d75aa1790f298d6bea74ef67e9a69ab"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.531.1/lightdash-cli-3.531.1-linux-x64.tar.gz"
    sha256 "e23a49c1bb32af28fe95b34c6c8981ba3bda6355897bc9b3c800cd5322a60650"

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
