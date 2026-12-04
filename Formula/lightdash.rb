class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.520.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.520.0/lightdash-cli-3.520.0-macos-arm64.tar.gz"
      sha256 "1b0e660c91a4b6b5f8b609a119428d062020c2137d93892b9f28fcdea50e23da"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.520.0/lightdash-cli-3.520.0-macos-x64.tar.gz"
      sha256 "3f1890d730292ff0b9cebee44b482fdd11f8cb28537fd910137666e9b97c585f"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.520.0/lightdash-cli-3.520.0-linux-x64.tar.gz"
    sha256 "7c8711b1c817b13a0b8c0c949de24d9c952c5d19bc9cb70cb1970743fae6c0d6"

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
