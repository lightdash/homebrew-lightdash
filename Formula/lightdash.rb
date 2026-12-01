class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.479.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.479.0/lightdash-cli-3.479.0-macos-arm64.tar.gz"
      sha256 "c7080c24b8b598a05e8c9ae01d02d4f53a807b478ccadd6b87b71430432590d9"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.479.0/lightdash-cli-3.479.0-macos-x64.tar.gz"
      sha256 "e8793d997bc86c404f6f6279b9d8a3da9c845f6aff889378c3b40e4bb55c9c2d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.479.0/lightdash-cli-3.479.0-linux-x64.tar.gz"
    sha256 "1b6d64cd5ec78cc11612d41e080ebec243ec9ebc19f91ede7502ac6ff156291f"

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
