class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.552.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.552.2/lightdash-cli-3.552.2-macos-arm64.tar.gz"
      sha256 "5fa31553b3dce9737da263001e459ca25196db69fd3f153dc9513e434a61107c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.552.2/lightdash-cli-3.552.2-macos-x64.tar.gz"
      sha256 "c9d028ddd8eb7f4542bd3792e75d3b622f89f4e860d16e4a884b529a128cb682"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.552.2/lightdash-cli-3.552.2-linux-x64.tar.gz"
    sha256 "2b48d60b220f3d052fd7d17e2737e0cc964ed7772e978797de14f37554a8cb05"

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
