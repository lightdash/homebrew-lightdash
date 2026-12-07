class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.547.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.2/lightdash-cli-3.547.2-macos-arm64.tar.gz"
      sha256 "21a271e0f422524180c02aa5b62741e5a503b7884827c614f48cbc92eba7a8d1"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.547.2/lightdash-cli-3.547.2-macos-x64.tar.gz"
      sha256 "532c4be12455e70224bd6ebb9bab1ad145df9903ec67be6115436805c6562fa3"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.547.2/lightdash-cli-3.547.2-linux-x64.tar.gz"
    sha256 "4fa716cca979465077c7ee1d82177dfa620e869f61d26aeed135ab701cee30cd"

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
