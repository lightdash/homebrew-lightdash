class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.450.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.450.0/lightdash-cli-3.450.0-macos-arm64.tar.gz"
      sha256 "e4b798f5a3a453cdc5413f58e9de9a5f509f347f24356af81825928e2baa8b53"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.450.0/lightdash-cli-3.450.0-macos-x64.tar.gz"
      sha256 "19e19b909a60af31bf3bc46c349313b54cb384be0dd3f073e9c76ea072dacd27"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.450.0/lightdash-cli-3.450.0-linux-x64.tar.gz"
    sha256 "e40da5516fa08a1026887e24e5de8518016c2e769db6f7a1231d1e9a79bb0cc6"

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
