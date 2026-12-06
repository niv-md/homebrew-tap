class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.49"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.49/niv-0.2.49-darwin-arm64"
      sha256 "19676a9b5e85e54482ada12f2b9cba3c9baaace5ea0bef7c6608e55328422f30"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.49/niv-0.2.49-darwin-x64"
      sha256 "892bab586f8467cfc15d2b4c974c6ba06c11afd0f20a1f239b8562780a04429c"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
