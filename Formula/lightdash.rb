class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.460.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.460.0/lightdash-cli-3.460.0-macos-arm64.tar.gz"
      sha256 "3db9aef4db0db2d6419dec685568d8fb3f92f2960e64e757decf382ac0cb8c10"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.460.0/lightdash-cli-3.460.0-macos-x64.tar.gz"
      sha256 "cf1b32ea31260693721a031d3f9ea3889d38b77f76fae694e619a2b6aa20b72a"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.460.0/lightdash-cli-3.460.0-linux-x64.tar.gz"
    sha256 "818362e51602c77c37713e6b15c9d648f05209067875e4269c9db3cd36c0c1dd"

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
