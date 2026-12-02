class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.485.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.3/lightdash-cli-3.485.3-macos-arm64.tar.gz"
      sha256 "5a8dfb4522896612534c2565f9f3acf6e6f4bc7e5efdc8be6fe2396fd7440d08"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.3/lightdash-cli-3.485.3-macos-x64.tar.gz"
      sha256 "da8c32cf0c06d450ca293ae93e378d40836a54ed8b494265e129c0b717b01954"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.485.3/lightdash-cli-3.485.3-linux-x64.tar.gz"
    sha256 "45c25637b7f38068aa0d7a29e408f8a8035d4b4b55a0c6690554cce61fb75569"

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
