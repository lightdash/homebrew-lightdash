class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.524.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.524.1/lightdash-cli-3.524.1-macos-arm64.tar.gz"
      sha256 "9a6f1ec5913c3745445bfe9bff72914b4b1206fad1053b04105d74c929cd5e1a"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.524.1/lightdash-cli-3.524.1-macos-x64.tar.gz"
      sha256 "b56531fb0e6dc727fabb84194ffb10a86f8c3d63990d5dadaff7c6da1bb86cb2"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.524.1/lightdash-cli-3.524.1-linux-x64.tar.gz"
    sha256 "3a948a93e2397f9b7cb0b9dbd35f615cc0f6883f2b01544f06fc957db51683a1"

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
