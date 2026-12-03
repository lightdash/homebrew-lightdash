class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.512.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.0/lightdash-cli-3.512.0-macos-arm64.tar.gz"
      sha256 "cfa052c6d7c62e20d4bde6d3f79c38263cd8a1e5e280531c56f0cfe8aec83b28"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.0/lightdash-cli-3.512.0-macos-x64.tar.gz"
      sha256 "80639940a5438ce794f9d65fbbfedf5b4c7138a25a93e5506da4dce74671129b"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.512.0/lightdash-cli-3.512.0-linux-x64.tar.gz"
    sha256 "f1ea0be255d00b55cb379cda2a89c2bac5576420e67218f1ace3d66c9cd8ce9a"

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
