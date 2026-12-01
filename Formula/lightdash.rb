class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.483.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.483.1/lightdash-cli-3.483.1-macos-arm64.tar.gz"
      sha256 "c364067b77e9877bb675ef3860f7bcdf93a18c11aac2fecccbc09d5b5812cb4d"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.483.1/lightdash-cli-3.483.1-macos-x64.tar.gz"
      sha256 "32dd58bf51971e54a376af42d207727029aea38ae45ed3f86fbedcb6128c67fd"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.483.1/lightdash-cli-3.483.1-linux-x64.tar.gz"
    sha256 "055b7f5cd0ebd960b78b798aa96e072b8cb383896106bbbfc2f97496ec8eed28"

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
