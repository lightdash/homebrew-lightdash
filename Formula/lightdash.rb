class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.482.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.482.1/lightdash-cli-3.482.1-macos-arm64.tar.gz"
      sha256 "e018e8bfe47e90fa594990b3471dc90740c5f9a42971a5d776e1edfabeaf6103"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.482.1/lightdash-cli-3.482.1-macos-x64.tar.gz"
      sha256 "55f481d9bb6378b293717dea44b3bb410487bc98fab443be0a163c30d4e83a33"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.482.1/lightdash-cli-3.482.1-linux-x64.tar.gz"
    sha256 "aa607c4c2bb4eae88055e9075a498ccaf1c65161d1d0a6852cdbf6faab51762a"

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
