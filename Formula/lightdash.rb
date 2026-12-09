class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.0/lightdash-cli-3.553.0-macos-arm64.tar.gz"
      sha256 "3dfa2365478d5533ab5cb6dcfd5cffd795f0a0cb7ca1bfcb5e06acb3bdd39ea4"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.0/lightdash-cli-3.553.0-macos-x64.tar.gz"
      sha256 "7a7bb238d2193d6c54009ba14a668331be925dca3366a271f1fd2090eb3cd6c3"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.0/lightdash-cli-3.553.0-linux-x64.tar.gz"
    sha256 "28960018528139bd165941d465c169f9bcf60ff316835fdfbbbda093afd3107b"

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
