class Lightdash < Formula
  desc "CLI for the Lightdash BI platform"
  homepage "https://github.com/lightdash/lightdash"
  version "3.518.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.5/lightdash-cli-3.518.5-macos-arm64.tar.gz"
      sha256 "b7279a05405db4176e98bce2ed6ea64607de9adff156fb3d67deda01d29c4220"
    end
    on_intel do
      url "https://github.com/lightdash/lightdash/releases/download/3.518.5/lightdash-cli-3.518.5-macos-x64.tar.gz"
      sha256 "0288ee97442b1126b647845cde932347a8ebdd35839bb6dba3781149ea5e66f9"
    end
  end

  on_linux do
    url "https://github.com/lightdash/lightdash/releases/download/3.518.5/lightdash-cli-3.518.5-linux-x64.tar.gz"
    sha256 "78c0853710b8b09df85570327076b96005fa31cfe700a45dc50fc19d7932a5eb"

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
