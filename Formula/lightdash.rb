class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.551.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.551.2/lightdash-cli-3.551.2-macos-arm64.tar.gz"
      sha256 "d4d016b5103b4491c7b44e5c7d04f70018670a658ae25ba08e3dc046a3b22b10"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.551.2/lightdash-cli-3.551.2-macos-x64.tar.gz"
      sha256 "aad140cda8ac4a40d303256f1cedbf3e33ca14c8b9ae6bf2ee1b99555fa4243b"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.551.2/lightdash-cli-3.551.2-linux-x64.tar.gz"
    sha256 "5a40d1927ea9512124c4b139ee39ed8c097fd33e7c29f08c82cf2e83d9924fb7"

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
