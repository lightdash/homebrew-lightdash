class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.470.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.470.0/lightdash-cli-3.470.0-macos-arm64.tar.gz"
      sha256 "cf009404eb140c00d0e03a9be7edf3d7a4d2dd8d96a30723178f4c7cdc51cad0"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.470.0/lightdash-cli-3.470.0-macos-x64.tar.gz"
      sha256 "1ba6139795aaab950f9224a473dfc86688077d7c62caef851e1277a7a90f707d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.470.0/lightdash-cli-3.470.0-linux-x64.tar.gz"
    sha256 "ac9ad4a48debe866ba5e0461ca34184858626c8db17693e3758f97c43da25c43"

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
