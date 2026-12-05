class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.47"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.47/niv-0.2.47-darwin-arm64"
      sha256 "2421f0f8cebfbab9519eebb18ac79aaa99e3801e0d98975e04216361feec584e"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.47/niv-0.2.47-darwin-x64"
      sha256 "b8aa383d086f1bfc0b68ce229ba9b5ec719ac79b93632cad8feb9a380985e21d"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
