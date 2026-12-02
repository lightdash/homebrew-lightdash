class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.488.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.488.2/lightdash-cli-3.488.2-macos-arm64.tar.gz"
      sha256 "d0a02c8b8e3092c94b81bec3b5cd896e6f1e4f51195eae54019c971547ec5c7c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.488.2/lightdash-cli-3.488.2-macos-x64.tar.gz"
      sha256 "9ef9a2ac922512c5f9dc121c83fee6a06a5e972da1dc813714dc3f3b32176666"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.488.2/lightdash-cli-3.488.2-linux-x64.tar.gz"
    sha256 "0134a84c03ae453d7dbe33e76ad1a1f16d41b63093099370aa9abd4debd7be32"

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
