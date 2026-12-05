class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.533.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.533.0/lightdash-cli-3.533.0-macos-arm64.tar.gz"
      sha256 "e209045cd10509704f8020ee634b36dd4bb4fe854128eff753188b039b2842b7"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.533.0/lightdash-cli-3.533.0-macos-x64.tar.gz"
      sha256 "d215055fdc04b009d5a185d5910d3b4b80e9d78bae01cd946ecbaecb246daa93"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.533.0/lightdash-cli-3.533.0-linux-x64.tar.gz"
    sha256 "bc816ef80558b226f7f067e5681729161f1bde07168f2c09fc2d241e2fe23563"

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
