class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.498.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.498.0/lightdash-cli-3.498.0-macos-arm64.tar.gz"
      sha256 "3610c7f72ce42d65bf89c3d57f7dd480d683ee6f27dd56776f5a9fb519bdb586"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.498.0/lightdash-cli-3.498.0-macos-x64.tar.gz"
      sha256 "74dedee648d611081a67d1082186005fbc875b9e40ee3cfd5fc3726fdf711943"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.498.0/lightdash-cli-3.498.0-linux-x64.tar.gz"
    sha256 "e6ed12a1a0db8924d84463ae35000019c2885d5e18d5d285bb0499a935262019"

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
