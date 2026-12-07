class Mosaik < Formula
  desc "Sign in to Mosaik and use its products from a terminal or agent"
  homepage "https://auth.mosaikhq.app"
  version "2.4.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v2.4.0/mosaik-2.4.0-darwin-arm64.tar.gz"
      sha256 "c62ec015a445fee4fc35ac610fac34705d790748dcecc520ac97110424d608c3"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v2.4.0/mosaik-2.4.0-darwin-x64.tar.gz"
      sha256 "57c72dd1031fbdc30f0376a6dc8be2f03c6d5860a0f9abcecc8349eea9013c5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v2.4.0/mosaik-2.4.0-linux-arm64.tar.gz"
      sha256 "631be3e8d964afa21856f79a432b0dbdfc3631c1fcfd8a4ff1f0dd873e8d3604"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v2.4.0/mosaik-2.4.0-linux-x64.tar.gz"
      sha256 "ed2a6bcaf6b4d137ec1d47a3f59d31ca7498df54bcde17504a10bff6a8626495"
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
