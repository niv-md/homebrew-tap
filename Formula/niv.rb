class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.48"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.48/niv-0.2.48-darwin-arm64"
      sha256 "67e4b7ad92598d52e92142382b00dc75de048398a61449294d505f5bf6476c22"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.48/niv-0.2.48-darwin-x64"
      sha256 "d96672de897dd831d72a1bf67ce95f77a422971fe10d0e99cc0e7ef1814e42d7"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
