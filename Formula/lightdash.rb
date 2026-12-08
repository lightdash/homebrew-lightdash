class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.552.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.552.0/lightdash-cli-3.552.0-macos-arm64.tar.gz"
      sha256 "87002ce7f50036549fd24ddee90845b1b2daa18191cce485886b2e099d36000d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.552.0/lightdash-cli-3.552.0-macos-x64.tar.gz"
      sha256 "2c8be6b2fbdbd1d2245799308cabcbc82f84587c0e11824ad0154f461ee318c7"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.552.0/lightdash-cli-3.552.0-linux-x64.tar.gz"
    sha256 "f2d78fcfaa1e31dc80da08299c26bf1551ec7639300cab2db04ce9fb29fee8f6"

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
