class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.505.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.505.2/lightdash-cli-3.505.2-macos-arm64.tar.gz"
      sha256 "791a481a789e6bb1b7cefaa97d3daadcd4b86aef2f79a5907f5d72fae841d92d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.505.2/lightdash-cli-3.505.2-macos-x64.tar.gz"
      sha256 "d138cfad836f444e25550689dad35709c86a80b842d43d6df86f4b5db72bcbfe"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.505.2/lightdash-cli-3.505.2-linux-x64.tar.gz"
    sha256 "b7cc76285e8584a50cb18b1a321619c070657738f2505d0ebdb09f2b90294ece"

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
