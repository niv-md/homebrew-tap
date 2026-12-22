class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.61"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.61/niv-0.2.61-darwin-arm64"
      sha256 "07d754d85677a270b0def20bae4bcdea5795a4ca0267527ad0d015abbd76e7b4"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.61/niv-0.2.61-darwin-x64"
      sha256 "12147016554bfc4a86a314cf08a5f427863b9be06457d51406b9ff147344efc3"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
