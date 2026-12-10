class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.50"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.50/niv-0.2.50-darwin-arm64"
      sha256 "4c5a55274b3b86621cd1cd4a7231680ba3182fad4ddde56c57d459523633260e"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.50/niv-0.2.50-darwin-x64"
      sha256 "56e58593c76053afffd104952ed8c8ddc7baa81edd0a2c558f289fe47985f1a8"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
