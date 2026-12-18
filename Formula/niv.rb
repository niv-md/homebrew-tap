class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.56"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.56/niv-0.2.56-darwin-arm64"
      sha256 "d5794c56a7c5ef8c2507fecd28621b5edfe2be5201e435d7480573ca9af4057d"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.56/niv-0.2.56-darwin-x64"
      sha256 "01ac0986c176f7fe9c7e159c512cf818534e3d96c67a76532d0ceeb9ec8298f5"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
