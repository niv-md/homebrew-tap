class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.52"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.52/niv-0.2.52-darwin-arm64"
      sha256 "0c8d0ec300897d2e5f2ee8fac3f889260e27f584a455edf67014ecba489f0939"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.52/niv-0.2.52-darwin-x64"
      sha256 "e0b7b1b2e9b11cebc24f3bf60820f827ad7cdbf9e4d499a0fd41b6ce16f97b56"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
