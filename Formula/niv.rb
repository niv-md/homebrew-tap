class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.59"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.59/niv-0.2.59-darwin-arm64"
      sha256 "3c08fcf9f8d0463a140c8d9cc13e49d38c0b3925a668c02ebd603ecb729857ac"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.59/niv-0.2.59-darwin-x64"
      sha256 "d3bf35c95a3f766352492965d588e3c6af291a2d89aa9189bda99d485cb38acd"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
