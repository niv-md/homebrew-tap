class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.58"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.58/niv-0.2.58-darwin-arm64"
      sha256 "192fdadf8e2797a2cf7bdd609043a9497351ef7d8566be0d0c0f4b1d68dd0f6b"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.58/niv-0.2.58-darwin-x64"
      sha256 "fc8b51138fce4abf34c9b5e4ed96127341497584c41e02e7dc7941387eda27c5"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
