class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.546.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.546.1/lightdash-cli-3.546.1-macos-arm64.tar.gz"
      sha256 "63b7afa101ee67c1233fcff2d12313bfe2611ae8749782c224f6fc5767c0eddf"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.546.1/lightdash-cli-3.546.1-macos-x64.tar.gz"
      sha256 "9afd8a071aa20dac206b1fe64063a4cbc34feeae500f45d8a379b47b4454ca7c"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.546.1/lightdash-cli-3.546.1-linux-x64.tar.gz"
    sha256 "436962210a948d9c0ad346b7e24eaaf91468bc4784d223f1d0d8dc1cc2674ea3"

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
