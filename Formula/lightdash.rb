class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.508.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.508.0/lightdash-cli-3.508.0-macos-arm64.tar.gz"
      sha256 "f30405d8fd743f46d433d39fbecd24b7d8f185304a4f74dea64305bb61ee43fd"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.508.0/lightdash-cli-3.508.0-macos-x64.tar.gz"
      sha256 "3e5ea72592c133a17b1fa5e663b2f85b3732791dffd42e07911476b6b9f06ca9"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.508.0/lightdash-cli-3.508.0-linux-x64.tar.gz"
    sha256 "408d391d8b99bc780ffefdaca8bc9feae00178dd0d602475e71a041c7f9b6827"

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
