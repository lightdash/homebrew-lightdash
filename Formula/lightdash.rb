class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.563.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.563.2/lightdash-cli-3.563.2-macos-arm64.tar.gz"
      sha256 "36450ccdc04ea6a10739d4d0aa769303d905e567b54cc45041cbd92c780289b0"
    end
    on_intel do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.563.2/lightdash-cli-3.563.2-macos-x64.tar.gz"
      sha256 "19878b762e9898f25f5dcb277212bd2bbcabfbbb7929a0c5dd6d9c725c373edc"
    end
  end

  on_linux do
    url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.563.2/lightdash-cli-3.563.2-linux-x64.tar.gz"
    sha256 "26d48ecc9a2bdeb39b01d85df12a8d195f392e95a4b748bcd7ebfdf0a71c4242"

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
