class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.8/lightdash-cli-3.553.8-macos-arm64.tar.gz"
      sha256 "f61f01044419590c04749ddbf99e86654f36910bd8844d68ad3daee204bef18c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.8/lightdash-cli-3.553.8-macos-x64.tar.gz"
      sha256 "8b19dbc7262ec6797272e2f3ed6e9ce63049359a65a44ec977f639dec05e4f11"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.8/lightdash-cli-3.553.8-linux-x64.tar.gz"
    sha256 "a822c501969c8b4e19fa83317358fd43ffc17b94218be5b5d0f58b92db58ddd9"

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
