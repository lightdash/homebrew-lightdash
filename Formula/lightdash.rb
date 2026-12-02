class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.485.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.4/lightdash-cli-3.485.4-macos-arm64.tar.gz"
      sha256 "f29eccf67173485d3b0d2bf840aee9b5a26bfa6aad8f873d4cf5b315664bf0c8"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.4/lightdash-cli-3.485.4-macos-x64.tar.gz"
      sha256 "10e875fc77ffe925de68adf57e66b69a6a669e7de7b14c521b82f0878d79d4c6"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.485.4/lightdash-cli-3.485.4-linux-x64.tar.gz"
    sha256 "cbd85c6d4b60ebd93d39b08d4e94134a64ad07eff43a08d7d0046b249ee59387"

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
