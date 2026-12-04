class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.528.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.528.0/lightdash-cli-3.528.0-macos-arm64.tar.gz"
      sha256 "4064ba94d6507017a432eb7fd077584215596dbe4688e797e5613ad3ebce3243"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.528.0/lightdash-cli-3.528.0-macos-x64.tar.gz"
      sha256 "74c18aae5bfbe14ae6bea6387aa058bf69cb9beda861adcf852a63943d2ce947"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.528.0/lightdash-cli-3.528.0-linux-x64.tar.gz"
    sha256 "da17b0254377089a01017595ba219fe0ad8f0f40c1a9a9c32499fc5b5649596c"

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
