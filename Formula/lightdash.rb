class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.563.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.563.1/lightdash-cli-3.563.1-macos-arm64.tar.gz"
      sha256 "da5a53b4f985fdd8de626b25336567c09e10697ac1264d490238f785b355779d"
    end
    on_intel do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.563.1/lightdash-cli-3.563.1-macos-x64.tar.gz"
      sha256 "b70ac773fc2b0e7e651c0cc6e69738562093ad5804f4345040ac2716c96d14e3"
    end
  end

  on_linux do
    url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.563.1/lightdash-cli-3.563.1-linux-x64.tar.gz"
    sha256 "2f21e9d4d5a7148db33a06bb28fe537208cde46b512ee068e2cc1af5243c9a92"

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
