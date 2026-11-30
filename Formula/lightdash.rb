class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.472.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.472.0/lightdash-cli-3.472.0-macos-arm64.tar.gz"
      sha256 "c9dabd657d0a094d094f16beb227f4d869f132853cadd81df07cf839e10a5da4"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.472.0/lightdash-cli-3.472.0-macos-x64.tar.gz"
      sha256 "35f627f9bbaceb431bdb8cb66696acc6fe44584ea4d8c27200ff580e19381341"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.472.0/lightdash-cli-3.472.0-linux-x64.tar.gz"
    sha256 "bdca7911d866a372fbd50c3e7e641a6db7e5b0ff880b9f662057d21ee20f2329"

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
