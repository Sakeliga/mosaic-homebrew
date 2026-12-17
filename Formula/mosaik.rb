class Mosaik < Formula
  desc "Sign in to Mosaik and use its products from a terminal or agent"
  homepage "https://auth.mosaikhq.app"
  version "3.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.1.0/mosaik-3.1.0-darwin-arm64.tar.gz"
      sha256 "a0b16c16158b812f12f62d9b5fb43491bb7c817a6d98dcfa6e42eb189116b909"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.1.0/mosaik-3.1.0-darwin-x64.tar.gz"
      sha256 "5b514dd2c6d620885c1ed6d297637390a383550f0ad0015589355110bd0a3ca0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.1.0/mosaik-3.1.0-linux-arm64.tar.gz"
      sha256 "828444c5787ecf2149d0fdd3f9750109ce780b711697871e67614ba1469887bd"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v3.1.0/mosaik-3.1.0-linux-x64.tar.gz"
      sha256 "ac7ac27d746f479bda60e8c035a6ea8c9128f5520633a9420bd4c4241582e0f0"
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
