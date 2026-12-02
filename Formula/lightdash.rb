class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.495.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.495.1/lightdash-cli-3.495.1-macos-arm64.tar.gz"
      sha256 "3131d94ed5e91d0c03def42630cf04dd01ddeffa07d1b7955406459b9d7efc78"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.495.1/lightdash-cli-3.495.1-macos-x64.tar.gz"
      sha256 "72a8b8438664822682f87b0e554900a20125d449126836c26f7e26bc6d540b03"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.495.1/lightdash-cli-3.495.1-linux-x64.tar.gz"
    sha256 "c48a7a29dbb4fe576c9918b1d3020297d2217d9ed44627ddaab9863de4b863d0"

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
