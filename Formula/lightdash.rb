class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.480.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.480.0/lightdash-cli-3.480.0-macos-arm64.tar.gz"
      sha256 "3cf83545f1aec045272b801c63749c7be1a75f225f149b834dd2e3156533302c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.480.0/lightdash-cli-3.480.0-macos-x64.tar.gz"
      sha256 "190126095bc60771dfbce746b467cae006d9f248b946c970c141660957755fd2"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.480.0/lightdash-cli-3.480.0-linux-x64.tar.gz"
    sha256 "723d9ccf6c946c941fb7d225f64435c0f938e1326a92f7b870fed0023d87636b"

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
