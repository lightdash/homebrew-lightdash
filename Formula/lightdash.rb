class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.518.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.3/lightdash-cli-3.518.3-macos-arm64.tar.gz"
      sha256 "0e59c42675cb6b560abc037686be6a16baf68413473734b4b6f968a122692b34"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.3/lightdash-cli-3.518.3-macos-x64.tar.gz"
      sha256 "ca42d2e00c8df8f17017c70f98e97ff6cc5e2f3aa9a1cb987bfe2b1fbf1994fa"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.518.3/lightdash-cli-3.518.3-linux-x64.tar.gz"
    sha256 "f75066e630f4b9231823445fefb751329e519d47b885845ac4a7aafbb3f2c450"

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
