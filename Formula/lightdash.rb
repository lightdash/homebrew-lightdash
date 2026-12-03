class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.505.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.505.0/lightdash-cli-3.505.0-macos-arm64.tar.gz"
      sha256 "f20aefdc4eb2e344f557ddec07a2eaf0222ae46111a8b2bff40b13bc7e09fc4c"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.505.0/lightdash-cli-3.505.0-macos-x64.tar.gz"
      sha256 "f6c477e95c85f1ad6243b2396b4ac42e8af857aa22e96d312202d53a76c0443f"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.505.0/lightdash-cli-3.505.0-linux-x64.tar.gz"
    sha256 "6e8a6a0b05e229315fc44a6954ef7129d46942d2f00b3542e1bf3b60ad4d5554"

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
