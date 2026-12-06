class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.546.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.546.0/lightdash-cli-3.546.0-macos-arm64.tar.gz"
      sha256 "324ca44f7a913da0c3244194f2b88a846926ad22aefe8f13dcba285a6f140a8f"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.546.0/lightdash-cli-3.546.0-macos-x64.tar.gz"
      sha256 "938b3b9a3a7be13cd59c84ea41bf4156542f78b7119cd73911d2dd2ceb2fc3b2"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.546.0/lightdash-cli-3.546.0-linux-x64.tar.gz"
    sha256 "2d29c3fc106b32eb53600d61699103f4c7998b42906c0bd2bd399cc15c7685e3"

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
