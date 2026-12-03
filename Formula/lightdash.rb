class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.512.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.1/lightdash-cli-3.512.1-macos-arm64.tar.gz"
      sha256 "b1bfd1dfb5215afa4c47c33559accc42554886248714098ac1b56598d9ea38ab"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.512.1/lightdash-cli-3.512.1-macos-x64.tar.gz"
      sha256 "83dabf0f56e0bd76c80ee33092f8e1337eaa49d7a7750428dba2e57907342e94"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.512.1/lightdash-cli-3.512.1-linux-x64.tar.gz"
    sha256 "049282dc23e921adc9e275112eec627495e6d9b724e7acccca612d340925392a"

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
