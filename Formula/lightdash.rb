class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.562.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.562.0/lightdash-cli-3.562.0-macos-arm64.tar.gz"
      sha256 "c54fce97a2f57800a6fc56cc0e71f6fb53ee9973a6906ee9746c4ef7bd226cc8"
    end
    on_intel do
      url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.562.0/lightdash-cli-3.562.0-macos-x64.tar.gz"
      sha256 "7c4b3b0f993744e1e95fa8f4cb6b409fd1ba3d1c7c4d2864efd5be79fff48d24"
    end
  end

  on_linux do
    url "https://github.com/lightdash/homebrew-lightdash/releases/download/3.562.0/lightdash-cli-3.562.0-linux-x64.tar.gz"
    sha256 "95a23d2793ad3c7542cb6e1362fd3f9556fe6aca08ab1ead6a7788e4ed3f2431"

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
