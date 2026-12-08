class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.6/lightdash-cli-3.550.6-macos-arm64.tar.gz"
      sha256 "24499e74e7248ce9fd5e2b1dfd05062e2ce78b9a6998fb0091e68f5c46423118"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.6/lightdash-cli-3.550.6-macos-x64.tar.gz"
      sha256 "0680c3165968d9a850811e05fff74b948c99356fa97827d48ede73ae41021b12"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.6/lightdash-cli-3.550.6-linux-x64.tar.gz"
    sha256 "2e0a2e34e657ed6b8dfd568842257f5b43b7ca6cf57828dabfc9d95c128961f2"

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
