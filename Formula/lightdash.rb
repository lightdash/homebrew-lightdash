class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.506.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.506.1/lightdash-cli-3.506.1-macos-arm64.tar.gz"
      sha256 "9b8754721dd90b98afd55da3beae8e4cd0b1a600f31e7bc0703352396619648c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.506.1/lightdash-cli-3.506.1-macos-x64.tar.gz"
      sha256 "d319d4cd5932222e0490c2613d3610c7ff1a847356f960ecb8de544e2db8d219"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.506.1/lightdash-cli-3.506.1-linux-x64.tar.gz"
    sha256 "be888bca1310b1a1ebe27c2f34b97d6b6c2c06af7b84228194d4b7d2bcc88f3c"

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
