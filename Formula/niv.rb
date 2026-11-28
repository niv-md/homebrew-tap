class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.44"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.44/niv-0.2.44-darwin-arm64"
      sha256 "c5092975b9868bd6924c2864ce7274d1fc733328cc85ba78eca8c3a09b720d58"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.44/niv-0.2.44-darwin-x64"
      sha256 "7b25f3556b22ba7706362a443f934fd4b25ed3d75ef53740464a4ba405238fef"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
