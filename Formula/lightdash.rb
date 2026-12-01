class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.482.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.482.0/lightdash-cli-3.482.0-macos-arm64.tar.gz"
      sha256 "df8b068dce3754155dfcf297a9ad1373942c40e883b46307ffd3ecfedbcb7876"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.482.0/lightdash-cli-3.482.0-macos-x64.tar.gz"
      sha256 "d49af280a8e28667ed05326e9203e921db9a1e4b5b0db38850ab1706fa90f223"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.482.0/lightdash-cli-3.482.0-linux-x64.tar.gz"
    sha256 "b84a482234fa67d1357a3b829b98480bbc8054862e20adbb862bf9b4f7bfcad0"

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
