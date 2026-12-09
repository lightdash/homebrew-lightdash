class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.3/lightdash-cli-3.553.3-macos-arm64.tar.gz"
      sha256 "6de4e937c62f9c855bd636d6c6bb47eaa4e9b403a7a0d9e35a620b19873ffd73"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.3/lightdash-cli-3.553.3-macos-x64.tar.gz"
      sha256 "f09e72b9d18aeeaf4463a21526313a3d7de611ac3e7f7ad69c905b121e60dd4b"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.3/lightdash-cli-3.553.3-linux-x64.tar.gz"
    sha256 "13888d2c088e96f3f1472603e5458ce3f7d985de9b65fce39ea861bbc0500f20"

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
