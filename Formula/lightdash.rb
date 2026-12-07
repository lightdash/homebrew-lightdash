class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.1/lightdash-cli-3.550.1-macos-arm64.tar.gz"
      sha256 "f17838924cc5fc11b9e8d89def85c13f28c42a546976d472c2f5898728de566d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.1/lightdash-cli-3.550.1-macos-x64.tar.gz"
      sha256 "8d754790608df0ca4dd57188307ed3b4326169f3c1cf304ce21a366cf4b582db"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.1/lightdash-cli-3.550.1-linux-x64.tar.gz"
    sha256 "d0bf6878eab6c3f85f0c83b7ce1cd1ee6e0bcd4548a38996383fed73099e4527"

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
