class Gridpin < Formula
  desc "Offline geocoder: addresses to coordinates from a country sheet"
  homepage "https://gridpin.dev"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gridpin/gridpin/releases/download/v0.11.0/gridpin-aarch64-apple-darwin.tar.gz"
      sha256 "af65c4ec4601bf5f699598f012ae2f2621987c318163cce422cc16a65cc5865d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/gridpin/gridpin/releases/download/v0.11.0/gridpin-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f74f094b1956de327495f40dd13ec342802b403ea5eac1529fcffaf530bdf35"
    end
    on_intel do
      url "https://github.com/gridpin/gridpin/releases/download/v0.11.0/gridpin-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5493e41aba981265ee24df0f1d0ba0c8ed828168172a70227d02b1e4305e60e"
    end
  end

  def install
    bin.install "gridpin"
  end

  test do
    assert_match "gridpin", shell_output("#{bin}/gridpin --version")
  end
end
