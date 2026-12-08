class Mosaik < Formula
  desc "Sign in to Mosaik and use its products from a terminal or agent"
  homepage "https://auth.mosaikhq.app"
  version "3.0.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.0.0/mosaik-3.0.0-darwin-arm64.tar.gz"
      sha256 "0d58fe0089f85f2cbce1d986d9bae27ef5d9ee2a5681a149a303346301411720"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.0.0/mosaik-3.0.0-darwin-x64.tar.gz"
      sha256 "00b14fe2ffe4802d065373c9867cf91244513e5f5ae9e4a56af18027da2a89fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.0.0/mosaik-3.0.0-linux-arm64.tar.gz"
      sha256 "25ad1547f883da085252320b63b254629445c76e3ea4a8919bca2ba20c6ecb13"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.0.0/mosaik-3.0.0-linux-x64.tar.gz"
      sha256 "afa358f43f513462e87b319baf4f51a17cf9bc0ee5e2730a6cfc96bd92eb5280"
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
