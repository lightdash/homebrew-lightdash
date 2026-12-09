class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.5/lightdash-cli-3.553.5-macos-arm64.tar.gz"
      sha256 "7e0a69767ec90a8672651d8fcd9e65ec74972f2893aee56239221d87b6d78a29"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.5/lightdash-cli-3.553.5-macos-x64.tar.gz"
      sha256 "994edc959bb2e39e033e6e1e443a7280576065e5fa754a06c6649147d1a03e46"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.5/lightdash-cli-3.553.5-linux-x64.tar.gz"
    sha256 "e9a73eda28f2347db1d2e250ff4cc36fde052e947d615efb96bb4bbc07aef71c"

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
