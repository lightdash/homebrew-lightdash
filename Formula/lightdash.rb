class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.465.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.465.1/lightdash-cli-3.465.1-macos-arm64.tar.gz"
      sha256 "daf6b61cffbc6a769762922d466283656db113fb09a74189547a7f8953c67408"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.465.1/lightdash-cli-3.465.1-macos-x64.tar.gz"
      sha256 "99aa7d376d295c8889d627ce0f4be34bbf3e923390634d9648b9e04649cb5e2e"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.465.1/lightdash-cli-3.465.1-linux-x64.tar.gz"
    sha256 "7adae9da67fe9fdf1c832e02703ce17b46f1b1196134fde833a30850322e817f"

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
