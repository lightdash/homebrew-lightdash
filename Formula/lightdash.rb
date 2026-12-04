class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.518.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.6/lightdash-cli-3.518.6-macos-arm64.tar.gz"
      sha256 "0861e3dd38c2dbb8fb3a036e0944d74baa0294974735076a8accec3b4032ee58"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.6/lightdash-cli-3.518.6-macos-x64.tar.gz"
      sha256 "e8eb7615078441bb347c161257a0515203fd66f800c60eb15c94452c7e90c6be"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.518.6/lightdash-cli-3.518.6-linux-x64.tar.gz"
    sha256 "ff7663fab1cd82248f8758d1a135ee376b8065713c9e2ea3ee95bf5033335a3c"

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
