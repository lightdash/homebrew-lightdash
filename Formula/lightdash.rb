class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.485.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.1/lightdash-cli-3.485.1-macos-arm64.tar.gz"
      sha256 "dd62b0808fbb140ef26da6f1342cca0b593430180d2a444f35165d932a557b63"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.1/lightdash-cli-3.485.1-macos-x64.tar.gz"
      sha256 "3d98334185f39b1e3e534a57d43712932abf8c2d492353e70562de5308e147be"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.485.1/lightdash-cli-3.485.1-linux-x64.tar.gz"
    sha256 "fd00f44d9326f6321b8a742f01f6ac6451802fde22d69a82a977af7811a25828"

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
