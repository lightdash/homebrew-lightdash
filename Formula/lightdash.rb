class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.465.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.465.0/lightdash-cli-3.465.0-macos-arm64.tar.gz"
      sha256 "6a4173fb9e58432ab63fa8b94da7aa2ad92c730c1fa6fea8f80b231dbf3ed92c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.465.0/lightdash-cli-3.465.0-macos-x64.tar.gz"
      sha256 "3408d5809edd679d0b88610bfa92373e22b13660cd37b2a902b2b67467d963b9"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.465.0/lightdash-cli-3.465.0-linux-x64.tar.gz"
    sha256 "89100db980625250d71b7e06fe9081fa6426c7a4c8cd9fd7fe36219496dad599"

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
