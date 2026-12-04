class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.518.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.0/lightdash-cli-3.518.0-macos-arm64.tar.gz"
      sha256 "ed9dd906ce98bc033564ab4ff04494aa2d0c86d93eb2b48633750c92fb4b4bc8"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.0/lightdash-cli-3.518.0-macos-x64.tar.gz"
      sha256 "4d74404bb7f040446dd98ba963ea94a4e159680ea33b90b940586eb083885b27"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.518.0/lightdash-cli-3.518.0-linux-x64.tar.gz"
    sha256 "41473578b3e48bbcd6f42cd7203219855bada638735d5ff4ce539ee2879e0100"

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
