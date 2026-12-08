class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.10/lightdash-cli-3.550.10-macos-arm64.tar.gz"
      sha256 "eca535993578d81e292fa93fec04b07030b174ab74739391a874fc1eb7e7756e"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.10/lightdash-cli-3.550.10-macos-x64.tar.gz"
      sha256 "62fb29e757ad1eccd8cae0cde701654236761e3c7af6637e91c67e57b917bbaf"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.10/lightdash-cli-3.550.10-linux-x64.tar.gz"
    sha256 "7693128909a26615b8d2813cbacd15312e9d98bc29e0aa413d189e4387fc01ba"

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
