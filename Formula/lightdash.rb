class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.511.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.511.0/lightdash-cli-3.511.0-macos-arm64.tar.gz"
      sha256 "7af498bcc4d46f85e5f8a10f8df41c9c7ed84622c1788ab676a1a2f3db81eeea"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.511.0/lightdash-cli-3.511.0-macos-x64.tar.gz"
      sha256 "f672b633e56c7948fb0f2bd395fc6a0f37cb78092c97993c1048f71408d549d6"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.511.0/lightdash-cli-3.511.0-linux-x64.tar.gz"
    sha256 "63856ac815c7fb65ac45726aa0ce7453dbc9a7209146aa8bf5277b0dc0794922"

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
