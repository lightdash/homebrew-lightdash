class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.524.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.524.0/lightdash-cli-3.524.0-macos-arm64.tar.gz"
      sha256 "d3844207c31601c62a236e126916c78b08b89e846e75ba069123e8323d4fef2d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.524.0/lightdash-cli-3.524.0-macos-x64.tar.gz"
      sha256 "ae0f03af5acb2d5bdb23164e0614f87947d5ac3115cf15f3b3bd06e3c2630b4c"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.524.0/lightdash-cli-3.524.0-linux-x64.tar.gz"
    sha256 "6ce8f0ecff9faf822b6bf70cf03bdd029a28566788e85db7ce185bf8ede083f6"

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
