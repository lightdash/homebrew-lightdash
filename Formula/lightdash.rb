class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.491.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.491.1/lightdash-cli-3.491.1-macos-arm64.tar.gz"
      sha256 "e2dcd89abb956fa78eb7c05201d2456766912a10c010eccbb3cf991063eef31f"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.491.1/lightdash-cli-3.491.1-macos-x64.tar.gz"
      sha256 "2c1d0fbbb04390f60f578769e57cd7d940a420f46310195f5381718fd7b61676"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.491.1/lightdash-cli-3.491.1-linux-x64.tar.gz"
    sha256 "3d99c62e833813a697a5f1d411476c885be4c1a159307cc1adaf8df5fc367d00"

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
