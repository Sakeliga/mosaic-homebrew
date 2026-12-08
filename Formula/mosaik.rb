class Mosaik < Formula
  desc "Sign in to Mosaik and use its products from a terminal or agent"
  homepage "https://auth.mosaikhq.app"
  version "3.0.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.0.1/mosaik-3.0.1-darwin-arm64.tar.gz"
      sha256 "eba1170c2dd9d49d88527e5df20e030f6eae1a1a1918d6186b041ec5472c818e"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.0.1/mosaik-3.0.1-darwin-x64.tar.gz"
      sha256 "e1442acc3a424eff60f11cecbd7078126ce0fde586f33d2fb07032159963152a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.0.1/mosaik-3.0.1-linux-arm64.tar.gz"
      sha256 "f25dece0642cc6a219fcdd06be9c23e9732828202356c1de4856573181a817e6"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.0.1/mosaik-3.0.1-linux-x64.tar.gz"
      sha256 "f317b873f97af98b8f00afed1c6f2abf771ac367642819854bfefc35bb120c53"
    end
  end

  def install
    # Homebrew also runs on 32-bit ARM Linux, where `on_arm` selects the 64-bit binary.
    unless Hardware::CPU.is_64_bit?
      odie "mosaik has no binary for a 32-bit machine. Run mosaik-#{version}.cjs with Node 24 instead."
    end

    bin.install "mosaik"
    pkgshare.install "guide.md"
    prefix.install "LICENSE"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mosaik --version").strip
  end
end
