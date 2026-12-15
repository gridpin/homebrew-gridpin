class Gridpin < Formula
  desc "Offline geocoder and reverse geocoder: one file per country, no API key"
  homepage "https://gridpin.dev"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gridpin/gridpin/releases/download/v0.13.0/gridpin-aarch64-apple-darwin.tar.gz"
      sha256 "e0db8a1b9791d8cb7ccd34c38cb944f47ee81aab6c3f0261a867d78914cb9369"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/gridpin/gridpin/releases/download/v0.13.0/gridpin-aarch64-unknown-linux-musl.tar.gz"
      sha256 "495ac04b420c33750206c589f7bea79c7cc1251a79574f0b761fc8ea50ae971a"
    end
    on_intel do
      url "https://github.com/gridpin/gridpin/releases/download/v0.13.0/gridpin-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4b97a01e6f6e7bf897ed38b00b0a9adb36bcac6868f6ef51861bc3081f75562"
    end
  end

  def install
    bin.install "gridpin"
  end

  test do
    assert_match "gridpin", shell_output("#{bin}/gridpin --version")
  end
end
