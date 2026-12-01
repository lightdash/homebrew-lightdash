class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.481.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.481.1/lightdash-cli-3.481.1-macos-arm64.tar.gz"
      sha256 "881e1e774e2011074a38d7dffc03441aaf33dd6172dbbd65da9293136517690d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.481.1/lightdash-cli-3.481.1-macos-x64.tar.gz"
      sha256 "02edbee414502b0528119cd2c6e8759fb1c4cff640cb1c8c295633c149c13900"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.481.1/lightdash-cli-3.481.1-linux-x64.tar.gz"
    sha256 "297ded80b159402b2a150cc37353b92bbdb81060906b976fcac9b12bfde2bffb"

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
