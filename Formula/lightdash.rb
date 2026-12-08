class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.550.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.2/lightdash-cli-3.550.2-macos-arm64.tar.gz"
      sha256 "4e539c49535e6fbca20022e83d38375f6298859c3fe30c872ec65243c2b779cc"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.550.2/lightdash-cli-3.550.2-macos-x64.tar.gz"
      sha256 "648f6565cbfd089eee16ac337fd01e26a39a6914ec0ba767cdddbef18968c7fd"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.550.2/lightdash-cli-3.550.2-linux-x64.tar.gz"
    sha256 "61ccfbf1a16453735fd38068c459b5658ddf807bec7ff007643f9b527e4e683d"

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
