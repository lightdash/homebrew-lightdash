class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.469.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.469.0/lightdash-cli-3.469.0-macos-arm64.tar.gz"
      sha256 "c88ec7e5bacc49a2d23e9745cb1224a0867cbd2d7000570b6c73bb1443106de0"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.469.0/lightdash-cli-3.469.0-macos-x64.tar.gz"
      sha256 "98b368819446c8883dfc5bcb294c94c54282980c481207773950523f3e95b32f"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.469.0/lightdash-cli-3.469.0-linux-x64.tar.gz"
    sha256 "a4487860855dc0634d6db220788e2c17044158d35c52b1af49aa5e9cc6006710"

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
