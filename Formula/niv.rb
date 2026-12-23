class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.62"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.62/niv-0.2.62-darwin-arm64"
      sha256 "916337c820a377269cc77cf3ee961b91ec08e0305e245d5628f5cec17e651dd0"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.62/niv-0.2.62-darwin-x64"
      sha256 "19cb32244f5cdcb2e6a364a804a1ba935d4feefcf18034bddce5727b6f477c3a"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
