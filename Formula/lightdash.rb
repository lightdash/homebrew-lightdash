class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.497.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.497.0/lightdash-cli-3.497.0-macos-arm64.tar.gz"
      sha256 "b5fe1a5123cfde2f023825aeebf228df6ac5afc9dd0ebefca5aab31fbce8af24"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.497.0/lightdash-cli-3.497.0-macos-x64.tar.gz"
      sha256 "04fe22220d559c78381e547e1efb762ffa63b3fbbe87bfeb08e308eed865afb4"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.497.0/lightdash-cli-3.497.0-linux-x64.tar.gz"
    sha256 "a4c7bc454797f3be55cd1fa2f5210355545735cd7cd10b4d284fdc9851fcd466"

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
