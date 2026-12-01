class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.478.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.478.2/lightdash-cli-3.478.2-macos-arm64.tar.gz"
      sha256 "56dd94feb900b78391b7fe9b19810fe86842a62739e677d3f5a5f3bbafd2cb46"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.478.2/lightdash-cli-3.478.2-macos-x64.tar.gz"
      sha256 "1bba87de927ec9407fe34876a6ea92a438c9d943707e94af44506b25fe333f0e"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.478.2/lightdash-cli-3.478.2-linux-x64.tar.gz"
    sha256 "eb6cc6c8e332ff837134c6ebf031b7aacd87580517b3e27f0bd9396b07c9e190"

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
