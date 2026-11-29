class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.449.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.449.5/lightdash-cli-3.449.5-macos-arm64.tar.gz"
      sha256 "75d41f2017b795b115c1c137896ec3856a52c0239423aeee3cc29f12893c33a3"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.449.5/lightdash-cli-3.449.5-macos-x64.tar.gz"
      sha256 "daa4618d610ad161dfa946a816f5ad575c0a0156036a36e07995e6ab7dc13ba4"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.449.5/lightdash-cli-3.449.5-linux-x64.tar.gz"
    sha256 "31344066bc22508a4a7cd5335f16357ebfabdf82d5154c70c42c75f2426999e3"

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
