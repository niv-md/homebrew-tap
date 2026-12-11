class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.51"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.51/niv-0.2.51-darwin-arm64"
      sha256 "1f5ea4662431588d5440124f0edf8dbcbcae11ce6682db70c25114b27733a506"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.51/niv-0.2.51-darwin-x64"
      sha256 "21fc3e3d5a4c303d248e1d3e2c7555dfcf5a80ce28bae4700eb8b2b7a018b7c4"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
