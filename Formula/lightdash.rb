class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.459.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.459.2/lightdash-cli-3.459.2-macos-arm64.tar.gz"
      sha256 "c72c5352f3000a17812f158c79914b69386e45481504e34aef6ad46a59e8585f"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.459.2/lightdash-cli-3.459.2-macos-x64.tar.gz"
      sha256 "a56f557a1fb2cee7367e84598f39a107cc8f1f17a3a8876c254a3f95772010f0"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.459.2/lightdash-cli-3.459.2-linux-x64.tar.gz"
    sha256 "cc1d347ab9922655a6c4d79c332be7d1bc11ae906a725a234335f5c38658fe4a"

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
