class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.526.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.526.2/lightdash-cli-3.526.2-macos-arm64.tar.gz"
      sha256 "139e6fac5f505cdf5c8bcecf0aef336f86a91eaa98d4502d5ddc7c83f3a6edeb"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.526.2/lightdash-cli-3.526.2-macos-x64.tar.gz"
      sha256 "26b36f8056e880e59bd24ffef5d38346963d1c57d3e1c456121a727d740e343f"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.526.2/lightdash-cli-3.526.2-linux-x64.tar.gz"
    sha256 "3fdfebacb0956d1f6eef675fd4b98575f81434bf4d727dda319d5c42e942b8e2"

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
