class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.55"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.55/niv-0.2.55-darwin-arm64"
      sha256 "8585c86b0178915d6b066322912058248ef851d8c9c0a19f327d6eb5515a179c"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.55/niv-0.2.55-darwin-x64"
      sha256 "8ba4040ef77b277c3732263e0ca0e01556499ffa4dda71a5808e8a9b13d5bc67"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
