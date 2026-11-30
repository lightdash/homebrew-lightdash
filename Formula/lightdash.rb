class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.462.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.462.0/lightdash-cli-3.462.0-macos-arm64.tar.gz"
      sha256 "f698c76f5e60169cf8a32d39a0fc7b29d674f5934d75c291be9b2133b6f65f27"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.462.0/lightdash-cli-3.462.0-macos-x64.tar.gz"
      sha256 "34852bd94024ad70094674fd92bf25af93a7ad0828fb4c68be85706ffab85a03"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.462.0/lightdash-cli-3.462.0-linux-x64.tar.gz"
    sha256 "bfeac8878e90a2e8817848143f6ac254d97f0e5d7fa8c453a0caad012884d799"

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
