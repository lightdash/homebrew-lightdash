class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.9/lightdash-cli-3.550.9-macos-arm64.tar.gz"
      sha256 "4c1ba2082e04106c9ea72c4531a346d714b6ca64ed722ae9df663f2237ea45aa"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.9/lightdash-cli-3.550.9-macos-x64.tar.gz"
      sha256 "684e43172053b3b19c1386116cf5bfdb5b518de9932f7a25b31b6e74be557500"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.9/lightdash-cli-3.550.9-linux-x64.tar.gz"
    sha256 "f09faf85dc769608650951890910de325887b64d4e47fdb8f6e3c24907bd7280"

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
