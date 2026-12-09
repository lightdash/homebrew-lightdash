class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.9/lightdash-cli-3.553.9-macos-arm64.tar.gz"
      sha256 "52ee35713879bde08aa53887fdce2938d4c65b4d06716980891aec055d2c5b7c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.9/lightdash-cli-3.553.9-macos-x64.tar.gz"
      sha256 "b0e1bcd36d06bda8c322974221e5c5eae4e377da5710c5e17f0b156a7da24176"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.9/lightdash-cli-3.553.9-linux-x64.tar.gz"
    sha256 "ee6d6d7c00c0766def10f7297f13db9b82bdc3216de7cbd5665358d9d37d95a5"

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
