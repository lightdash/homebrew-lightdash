class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.478.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.478.1/lightdash-cli-3.478.1-macos-arm64.tar.gz"
      sha256 "aed40e6c467dac135e44d69810edaf4d65cc4a915079a154ed17f6ff8f6a60ad"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.478.1/lightdash-cli-3.478.1-macos-x64.tar.gz"
      sha256 "ffe698fc73dad586b4339d77b20336f8449dc9b8c21eb97d30362373f596114c"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.478.1/lightdash-cli-3.478.1-linux-x64.tar.gz"
    sha256 "d9250f7dbdac213c368dc6e5c18a2bbe971736a2eec07921b15f1e92acf27937"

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
