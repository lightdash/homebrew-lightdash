class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.476.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.476.0/lightdash-cli-3.476.0-macos-arm64.tar.gz"
      sha256 "f6b52df5a7a5ee886f5a441346a1b2e2f9da481ce76bf6880b885ed55b60ff24"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.476.0/lightdash-cli-3.476.0-macos-x64.tar.gz"
      sha256 "ffbdddf564c2b1a60fdaa6f9c9109b2e20f441e53409b840194049357e2b5292"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.476.0/lightdash-cli-3.476.0-linux-x64.tar.gz"
    sha256 "48034bc3aa9d9c2af36f22e96d3252c6bbdddbee49dc6f1537a0f711b53cb6c5"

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
