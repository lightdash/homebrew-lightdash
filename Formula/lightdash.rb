class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.456.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.456.0/lightdash-cli-3.456.0-macos-arm64.tar.gz"
      sha256 "3a38e4b4c814f212942b93c769f3aec7a075990b80d2ecff47dbc279a1688233"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.456.0/lightdash-cli-3.456.0-macos-x64.tar.gz"
      sha256 "1390b64f7df79926bc87a9f696ec10b417dc517b04c1f9b09077b0c979309c55"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.456.0/lightdash-cli-3.456.0-linux-x64.tar.gz"
    sha256 "033dc198cc3c6d0aa41929b17fe1396f651691b75f0013aa28e23f41cee85e0c"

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
