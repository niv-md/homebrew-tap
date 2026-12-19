class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.57"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.57/niv-0.2.57-darwin-arm64"
      sha256 "db1cfbf639e963ab54a7354d086b110f18850efd6079d2d45a95778a92b4a11b"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.57/niv-0.2.57-darwin-x64"
      sha256 "e0f961a96c0a14b686e6652e14cfadc0a0025506355da3df2a5e087819589c75"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
