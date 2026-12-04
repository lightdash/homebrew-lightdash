class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.521.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.521.0/lightdash-cli-3.521.0-macos-arm64.tar.gz"
      sha256 "34eb03b95397ba2554b46db11b4d5fe4d011136fa766802bfc76af259ed83b5d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.521.0/lightdash-cli-3.521.0-macos-x64.tar.gz"
      sha256 "212421815385ec83fb98aa5088920a94b8671ecd847459ab24ef17ce264ee367"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.521.0/lightdash-cli-3.521.0-linux-x64.tar.gz"
    sha256 "26f781e83c9e0ad4150311f86b69a421e6f5c81451ad150522c8798b9873db99"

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
