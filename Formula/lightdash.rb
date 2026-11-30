class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.474.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.474.0/lightdash-cli-3.474.0-macos-arm64.tar.gz"
      sha256 "20dadb4b02aa3cca54cffc3703aa938b63d930a2e709b951ee6d3fa12873636d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.474.0/lightdash-cli-3.474.0-macos-x64.tar.gz"
      sha256 "35a625b4edd8c5633c1c884fecc5141b0ab01e29ce23808d5912d65fba31ea68"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.474.0/lightdash-cli-3.474.0-linux-x64.tar.gz"
    sha256 "68289997c5df1fa66182a86101fc528993da54a1b920be9a85bc97c35a04f25f"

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
