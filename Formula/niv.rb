class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.46"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.46/niv-0.2.46-darwin-arm64"
      sha256 "fc066ef48f3b5c43c045b286f039e2d01ecb1d6b42d3fb277fe2485f2aa4023e"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.46/niv-0.2.46-darwin-x64"
      sha256 "e13582379af6873b82d8e307de4bdf39362a714168548f7dd8d3f578b7e062f7"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
