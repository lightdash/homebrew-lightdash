class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.547.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.0/lightdash-cli-3.547.0-macos-arm64.tar.gz"
      sha256 "91a1f28c8f9d2e1a8169f7983d0cf1add2b37ffb38db4bb146315ae5ee67bf59"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.0/lightdash-cli-3.547.0-macos-x64.tar.gz"
      sha256 "3170be0533031b9cf9d6ceab85745303dab723e060824821bd3fbf9acc787a0e"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.547.0/lightdash-cli-3.547.0-linux-x64.tar.gz"
    sha256 "ba6544da75d203f96d58c550e0be054dd80ba67a23381302ed5fbbb3ac64f1fb"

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
