class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.458.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.458.0/lightdash-cli-3.458.0-macos-arm64.tar.gz"
      sha256 "6cec17aa436d6e94350233919c7dcd26ec1d8c9b4f21a8855902aadee2ffdb39"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.458.0/lightdash-cli-3.458.0-macos-x64.tar.gz"
      sha256 "59f02879796af17d2ef258c70dcc8f4293ff4ceef4c8f39b709289eda542a998"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.458.0/lightdash-cli-3.458.0-linux-x64.tar.gz"
    sha256 "38bf20548c991e0893a7051ab6851d02f0afb5a04b8c081e91d5099ed6c58013"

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
