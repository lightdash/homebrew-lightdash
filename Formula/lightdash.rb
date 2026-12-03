class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.506.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.506.2/lightdash-cli-3.506.2-macos-arm64.tar.gz"
      sha256 "7c7e46d483c6b59408cab2f40cae832eb45a3ed82101194ffa71048b303a41fa"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.506.2/lightdash-cli-3.506.2-macos-x64.tar.gz"
      sha256 "c7edb946d42d0737d6ea101f99647ba6fe497b30afdaa1423c7c910ed1624900"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.506.2/lightdash-cli-3.506.2-linux-x64.tar.gz"
    sha256 "96a49b6026aeacfbc19aa2b786240628686504eaad5fe72660a4af99610f1d29"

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
