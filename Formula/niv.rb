class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.60"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.60/niv-0.2.60-darwin-arm64"
      sha256 "8f83170357ea7fda88980c7dc28d8187f33628a06079af9db799392a941b819d"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.60/niv-0.2.60-darwin-x64"
      sha256 "4c0226e76e30759ab0914d651b0a94d2afa6e7b07b81ede3a59d20f55d4852c6"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
