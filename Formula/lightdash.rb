class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.8/lightdash-cli-3.550.8-macos-arm64.tar.gz"
      sha256 "8dbaef955151ed8bfde9eaf9610a7f135730bd99826305983450d24a1c02607f"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.8/lightdash-cli-3.550.8-macos-x64.tar.gz"
      sha256 "3a88063c4c1efee261e62281f217ed18a6f65c34ce4c6ca7ecd5626c254cb0ec"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.8/lightdash-cli-3.550.8-linux-x64.tar.gz"
    sha256 "231d34e8aba263404bfab6532dc9f744b697f1ff1c8d850611ad52128d9721e0"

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
