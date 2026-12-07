class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.549.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.549.1/lightdash-cli-3.549.1-macos-arm64.tar.gz"
      sha256 "814f15a9139807734b6adeaa42fe1e427881994afe3f4437c68abed2115c1c03"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.549.1/lightdash-cli-3.549.1-macos-x64.tar.gz"
      sha256 "5accd4ce6c99303048436b87e609d92d38aca236832c89ada8da514244cdb74d"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.549.1/lightdash-cli-3.549.1-linux-x64.tar.gz"
    sha256 "8f4a54df6e78e40b6264c335ed18414969b45a62625c6e9ed86aeff783c342f7"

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
