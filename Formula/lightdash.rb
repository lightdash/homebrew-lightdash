class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.526.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.526.1/lightdash-cli-3.526.1-macos-arm64.tar.gz"
      sha256 "2ed8e59b632db77edd837349090011714488287c24720ec0eb2c734427b9835a"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.526.1/lightdash-cli-3.526.1-macos-x64.tar.gz"
      sha256 "4db44000534d05dbf4a526ed7805ecda548b6c385a7a8335a670db2b2049d6eb"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.526.1/lightdash-cli-3.526.1-linux-x64.tar.gz"
    sha256 "b2a6899e155508fbb5eb0d28cb2891097840570aaf9de61abad96753621f4d14"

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
