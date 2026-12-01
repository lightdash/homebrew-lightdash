class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.485.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.0/lightdash-cli-3.485.0-macos-arm64.tar.gz"
      sha256 "bb6122096c66970e833900dc6780b748476691f83b20df99d3c2f2abb7ae781c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.485.0/lightdash-cli-3.485.0-macos-x64.tar.gz"
      sha256 "076014fbd3934ca0c9c06195cb9aa18ca254b00de331bb78e33b2cc493a373a2"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.485.0/lightdash-cli-3.485.0-linux-x64.tar.gz"
    sha256 "df4509eb98320cfa814fffbeac6eb97d0424d51592c5740fd9611a5e10602985"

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
