class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.63"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.63/niv-0.2.63-darwin-arm64"
      sha256 "fb221c7add14df53fcc2770feba319f317e5dffdf3756f84997e1be24f82d761"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.63/niv-0.2.63-darwin-x64"
      sha256 "8ee43f679ebb7dd3eb760e5f4a9b6f101193f4fd14da600603b17e5750992484"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
