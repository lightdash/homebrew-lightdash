class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.515.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.515.0/lightdash-cli-3.515.0-macos-arm64.tar.gz"
      sha256 "b1fe149f1983461e27e933b3ccf6075cf4d5918e36f5902d797357e4f1d8d655"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.515.0/lightdash-cli-3.515.0-macos-x64.tar.gz"
      sha256 "511d440df47915820fec5d9c68e9b827fc64605f47893429fbbbf22adda74a20"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.515.0/lightdash-cli-3.515.0-linux-x64.tar.gz"
    sha256 "53f912a5a09048ae82beee2212b817f193cdab9824feb0438a0a57f73a6c1eaa"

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
