class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.516.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.516.0/lightdash-cli-3.516.0-macos-arm64.tar.gz"
      sha256 "cdf6ca3091ca1c7a71d960232f1bfb042a1b669df5963289bf074af6b228ea91"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.516.0/lightdash-cli-3.516.0-macos-x64.tar.gz"
      sha256 "a70a25cf897fa90819fe838c70f46fce76eebe330ea8964fa83c4b45b11c8e37"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.516.0/lightdash-cli-3.516.0-linux-x64.tar.gz"
    sha256 "a677f8c8cd4ec4cb47c35235566068b9f4e4d478ab8c585f937865b1182b2ee2"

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
