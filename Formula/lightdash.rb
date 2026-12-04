class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.521.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.521.2/lightdash-cli-3.521.2-macos-arm64.tar.gz"
      sha256 "ec7e87aae96a41c237306c1c4c4b430d1c01dfce4e9139c8bf367f5675f3eba9"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.521.2/lightdash-cli-3.521.2-macos-x64.tar.gz"
      sha256 "66506a19d115541704d41840c166617182f80f8db6de2bf671b23be46101afc2"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.521.2/lightdash-cli-3.521.2-linux-x64.tar.gz"
    sha256 "25261a0692bfc18b7277a66e2598aa004ae0fab5b3887026e4ff4554a57769ab"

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
