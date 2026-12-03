class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.501.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.501.3/lightdash-cli-3.501.3-macos-arm64.tar.gz"
      sha256 "3429cc6a611c1a67d749da601b5b5d4cd5a6c621b1ba68b6e226aac80bca8fc1"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.501.3/lightdash-cli-3.501.3-macos-x64.tar.gz"
      sha256 "48dc246051ba5bb42fbb7d1ea625ac2e9ebb71ec5decaa35fb3f251f45baf347"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.501.3/lightdash-cli-3.501.3-linux-x64.tar.gz"
    sha256 "75de7b5d7b70cbc0c9a4a6955bd39ed836f84de3656bae458557e920b7d476a6"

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
