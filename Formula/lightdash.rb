class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.529.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.529.0/lightdash-cli-3.529.0-macos-arm64.tar.gz"
      sha256 "1f8c67d7ef83c4d95e1ee589b4392c3d524c6324d970d9a21e0f0b1a4d1d5bac"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.529.0/lightdash-cli-3.529.0-macos-x64.tar.gz"
      sha256 "177ad0a14bd6f6593dbea2e2c3c7f8da5b58dd25982cef0d0c9d73839199d624"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.529.0/lightdash-cli-3.529.0-linux-x64.tar.gz"
    sha256 "35e76c1eaf660730f1dff375fcedd51e691b4e6db7eb529a2536c0239b913d9a"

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
