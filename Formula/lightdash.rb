class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.459.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.459.1/lightdash-cli-3.459.1-macos-arm64.tar.gz"
      sha256 "fc91fe0c77c888060c8209d381bd5332656207479bf5085a242a99df3bd31da5"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.459.1/lightdash-cli-3.459.1-macos-x64.tar.gz"
      sha256 "13527d5225d02e7ccd36c6fade98dfd1066cea9b3227c5e5b306dc977f9bdbe9"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.459.1/lightdash-cli-3.459.1-linux-x64.tar.gz"
    sha256 "eae35a317779316f1771649e164d0e09bf025c896b452ad94968f5feed5bf501"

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
