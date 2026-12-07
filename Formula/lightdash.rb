class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.548.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.548.0/lightdash-cli-3.548.0-macos-arm64.tar.gz"
      sha256 "f18a2768e3deccc86bca3f3e02b54ad67e91750b99258181221a410ce1f8a70e"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.548.0/lightdash-cli-3.548.0-macos-x64.tar.gz"
      sha256 "cfb217a2f9816ea2184b934e4cd6d37ecb0245e3990380ec3eec72c8f90db2cc"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.548.0/lightdash-cli-3.548.0-linux-x64.tar.gz"
    sha256 "b8e389a185e721a8060027ec1c6838a4271f5c9a14a30783eaddf0ad0f4edf6b"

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
