class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.489.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.489.0/lightdash-cli-3.489.0-macos-arm64.tar.gz"
      sha256 "f861e97082c6fff381fe4f7e42dd386c24ae41b12a3a63ef94f0425b49be9131"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.489.0/lightdash-cli-3.489.0-macos-x64.tar.gz"
      sha256 "cc7e3135a03f010e0c225a46d9c344d2be71359f48902646bc7030d97e8c89d4"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.489.0/lightdash-cli-3.489.0-linux-x64.tar.gz"
    sha256 "94e191a6c574bc80c00377c90d197e730965b3bce7388227bfca74aa38500f2a"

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
