class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.501.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.501.2/lightdash-cli-3.501.2-macos-arm64.tar.gz"
      sha256 "a4cb59bfb4701dc003632ad122cf23447915e2b621a70b5ac159eab121730592"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.501.2/lightdash-cli-3.501.2-macos-x64.tar.gz"
      sha256 "6f356ef0deb797e79393bc5a8489c158d35367c98c1c13565600e3f1f66f5773"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.501.2/lightdash-cli-3.501.2-linux-x64.tar.gz"
    sha256 "50d9bea16af19258fa40099953b783f21ede941b3b5d92e88b10b6ff918946c4"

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
