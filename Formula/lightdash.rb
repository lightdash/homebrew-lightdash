class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.563.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.563.0/lightdash-cli-3.563.0-macos-arm64.tar.gz"
      sha256 "122a2953b6e99ed3a3d7b2c8ac2dacde9dabff2c37ae0b826d91f2e64100e84f"
    end
    on_intel do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.563.0/lightdash-cli-3.563.0-macos-x64.tar.gz"
      sha256 "ff0471f83c8b5ac4cb2f732b2d38e04860c010e31eac69077045c1221379885b"
    end
  end

  on_linux do
    url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.563.0/lightdash-cli-3.563.0-linux-x64.tar.gz"
    sha256 "daaa7155155295197b8f3f3294a33061145aa09bd3bc523da21ddeb614e96f21"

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
