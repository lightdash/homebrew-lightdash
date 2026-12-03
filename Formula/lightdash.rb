class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.502.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.502.0/lightdash-cli-3.502.0-macos-arm64.tar.gz"
      sha256 "4ababf2bdcd32b12e92f995e7cebbcdf12719d9674549255a9a64005a398f872"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.502.0/lightdash-cli-3.502.0-macos-x64.tar.gz"
      sha256 "f153a08b4acf7c66523c6b38e3e27d38472e332c2dc80d20259076438188dd33"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.502.0/lightdash-cli-3.502.0-linux-x64.tar.gz"
    sha256 "ecfb2abeaeb68f92c3ade9954abe9d9e26834fa67fe0a47de35ddea72eb56e28"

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
