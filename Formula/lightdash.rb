class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.540.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.540.0/lightdash-cli-3.540.0-macos-arm64.tar.gz"
      sha256 "684d388e669fdb1237f6a60856b9d94010ba1bba3f2523a1b154ea078b1354c8"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.540.0/lightdash-cli-3.540.0-macos-x64.tar.gz"
      sha256 "c6f94aace6009718e42ceef28acbac04b3a3b7a6a5e4b277b659725112c0d0d8"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.540.0/lightdash-cli-3.540.0-linux-x64.tar.gz"
    sha256 "84a8992504c6bc75d6f7a2161815fc08bb21ff7efe53e0bcdcfe737e76a84003"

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
