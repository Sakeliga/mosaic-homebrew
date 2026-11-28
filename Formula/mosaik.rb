class Mosaik < Formula
  desc "Sign in to Mosaik and use its products from a terminal or agent"
  homepage "https://auth.mosaikhq.app"
  version "2.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v2.3.0/mosaik-2.3.0-darwin-arm64.tar.gz"
      sha256 "899e7f98b232bf78daddf4e87fed393760a9f8ac501c56153481519a83aecf2d"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v2.3.0/mosaik-2.3.0-darwin-x64.tar.gz"
      sha256 "0c75ec38ef5946387406a1356ba22efe18b6ba26db0092f016287a89d2c7a068"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v2.3.0/mosaik-2.3.0-linux-arm64.tar.gz"
      sha256 "89e4006c71670c03b86b9d5b4d15d95aa784bca102cecb2dc66c388a005b8f39"
    end
    on_intel do
      url "https://github.com/Sakeliga/mosaic-homebrew/releases/download/mosaik-v2.3.0/mosaik-2.3.0-linux-x64.tar.gz"
      sha256 "33d14d3b717e16d9bcde382a5c37994f30384ff9ed63be050171b684bc365bd5"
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
