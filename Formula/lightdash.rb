class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.517.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.517.2/lightdash-cli-3.517.2-macos-arm64.tar.gz"
      sha256 "f7ed8b6990e15ab4af7b773d42fddb04496d5a462a0c96685334fc530cb3143e"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.517.2/lightdash-cli-3.517.2-macos-x64.tar.gz"
      sha256 "999158f8312c181729daab7521791c43f69c05da90b4ca2cd7a8c9567915acc5"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.517.2/lightdash-cli-3.517.2-linux-x64.tar.gz"
    sha256 "d32f10d9441c062972039dae510b112c11ada1fdcdc067d87f657de6b287c6bf"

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
