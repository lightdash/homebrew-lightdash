class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.1/lightdash-cli-3.553.1-macos-arm64.tar.gz"
      sha256 "f12de15ae7654867fc9de3553944708e71df12da35a8eef04765b0a424cb4349"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.1/lightdash-cli-3.553.1-macos-x64.tar.gz"
      sha256 "158fe807305908eb82e9d4a35790d937dabb3bf900b073a3ecad99a2ac8fff0e"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.1/lightdash-cli-3.553.1-linux-x64.tar.gz"
    sha256 "fcc3e703f765676839dd446b8a9ff92cbdf71960457d1043cacbf829105d5e71"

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
