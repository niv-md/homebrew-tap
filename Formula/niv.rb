class Niv < Formula
  desc "Keep a folder of notes in sync with a Niv Space, end-to-end encrypted"
  homepage "https://niv.md"
  version "0.2.45"

  on_macos do
    on_arm do
      url "https://releases.niv.md/niv/0.2.45/niv-0.2.45-darwin-arm64"
      sha256 "c24798ad832c00f4b1d126f0ac1418ff727373c6d5e9ce42e44296dcfbaaf4cb"
    end
    on_intel do
      url "https://releases.niv.md/niv/0.2.45/niv-0.2.45-darwin-x64"
      sha256 "d0f4406233061607513f70e1d8a869543db359fd3d573dd40d8f01c2cd5e904f"
    end
  end

  def install
    bin.install Dir["niv-*"].first => "niv"
  end

  test do
    assert_match "niv #{version}", shell_output("#{bin}/niv --version")
  end
end
