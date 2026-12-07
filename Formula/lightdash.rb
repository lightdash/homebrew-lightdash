class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.549.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.549.3/lightdash-cli-3.549.3-macos-arm64.tar.gz"
      sha256 "f1f0ca92769e688e2a7120693228d84eb9016781a9e523933e5349c01ce6afa6"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.549.3/lightdash-cli-3.549.3-macos-x64.tar.gz"
      sha256 "1bd0873b23fbc7a93054997cdddf1a9b6ce306e722afcdc117ef3431713eb611"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.549.3/lightdash-cli-3.549.3-linux-x64.tar.gz"
    sha256 "0a3d4a2854078189bb7cab2a9f09c164dce6a0528563e46c3c2b285a7a2cf7fc"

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
