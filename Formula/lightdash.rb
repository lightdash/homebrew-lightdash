class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.519.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.519.0/lightdash-cli-3.519.0-macos-arm64.tar.gz"
      sha256 "c5de01958d8486e8683af42c7e17776022b484add1923c8a377c1e29a60556a5"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.519.0/lightdash-cli-3.519.0-macos-x64.tar.gz"
      sha256 "2ee618e6064c8b7b9af760662103a790366b0ce6277412f29d0db38bafdb7ceb"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.519.0/lightdash-cli-3.519.0-linux-x64.tar.gz"
    sha256 "3358687679a6c877571e9e38e12c4797f867c02ad0f576ae7cd776fee1da22e7"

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
