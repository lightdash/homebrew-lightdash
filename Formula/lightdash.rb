class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.457.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.457.0/lightdash-cli-3.457.0-macos-arm64.tar.gz"
      sha256 "46e2ea4702b2abb65a9898f145e4a2475f642fe5933bb72ba9b13f539156c379"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.457.0/lightdash-cli-3.457.0-macos-x64.tar.gz"
      sha256 "56545405f2454d20990415e4b059c8d66b536a78d48887e284ee110396c71882"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.457.0/lightdash-cli-3.457.0-linux-x64.tar.gz"
    sha256 "55304e0abb237f4b9f1ccd530865370e94cb7fc5152170560d18af3d12877d99"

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
