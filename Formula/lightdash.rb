class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.480.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.480.2/lightdash-cli-3.480.2-macos-arm64.tar.gz"
      sha256 "ca4d43b1604e2fb849f5468c59466281ef0921c1889d02469fbc6738d05cf299"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.480.2/lightdash-cli-3.480.2-macos-x64.tar.gz"
      sha256 "bd5067456c757d517ec439297e5d13c42ba7eb1761a18a96ff012274cb67eac1"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.480.2/lightdash-cli-3.480.2-linux-x64.tar.gz"
    sha256 "8d18ab627b8c64a08353f7393e2315f02ddd45fa34d213d1d543eaa16e2627f2"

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
