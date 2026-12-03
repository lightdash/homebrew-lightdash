class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.501.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.501.0/lightdash-cli-3.501.0-macos-arm64.tar.gz"
      sha256 "dadeb0d52db9a7360606bbcd7d684f7cb8501886864a3c936d09e14b7743c0fd"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.501.0/lightdash-cli-3.501.0-macos-x64.tar.gz"
      sha256 "89228b46b90e183ee673347f50971930f5698a55997aa85b63e55c99c37e4b6a"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.501.0/lightdash-cli-3.501.0-linux-x64.tar.gz"
    sha256 "be11c45b27db85f736639a45de8dfef91ca647a6e45f4cc15d39668b34ccd5cc"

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
