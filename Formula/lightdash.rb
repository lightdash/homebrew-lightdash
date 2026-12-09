class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.553.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.4/lightdash-cli-3.553.4-macos-arm64.tar.gz"
      sha256 "a89745a96d6f7c635109b75f280c381199a7cf07e18fbbfbe50f58b3a8184b06"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.553.4/lightdash-cli-3.553.4-macos-x64.tar.gz"
      sha256 "33186cbd07a4673216085b59daf22da975d8493f022fdb34319f4cc808173c91"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.553.4/lightdash-cli-3.553.4-linux-x64.tar.gz"
    sha256 "7bb6965659741fc5e4390897f26c76ebb5914b9f078e5ea67cddfb225c4d536c"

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
