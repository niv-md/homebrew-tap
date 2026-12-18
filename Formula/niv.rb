class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.54"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.54/niv-0.2.54-darwin-arm64"
      sha256 "769c09a0a165e42b46f223fa3688ddcb6443944f6e32ed9dd11614f7e6b7b1c6"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.54/niv-0.2.54-darwin-x64"
      sha256 "31f5b572403c6fc4d3efb5b7ba8ffa59fe3b3d30c8e06c57196edde2b5809a86"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
