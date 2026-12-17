class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.53"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.53/niv-0.2.53-darwin-arm64"
      sha256 "14e13502561ad0cce46fa1321a1ba30f2d4f9f4562ccad2619d056301bb052b6"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.53/niv-0.2.53-darwin-x64"
      sha256 "c1dc351c48ad299d37991c18d080e563d5f589cc369499775edfebe46a9c1b25"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
