class Gridpin < Formula
  desc "Offline geocoder and reverse geocoder: one file per country, no API key"
  homepage "https://gridpin.dev"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gridpin/gridpin/releases/download/v0.12.0/gridpin-aarch64-apple-darwin.tar.gz"
      sha256 "de349d316b27fa90b1c122899d3307b2930b2588277773f05f21cb88a9809624"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/gridpin/gridpin/releases/download/v0.12.0/gridpin-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d76a4a66483a892137744222c293b9ac1ebb51b1548ec84cef2121021bdaf6a8"
    end
    on_intel do
      url "https://github.com/gridpin/gridpin/releases/download/v0.12.0/gridpin-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "50e2f7f75cf6c93083acccff3693f0f1a62fb80ea151bc2acc897e26c6c9e533"
    end
  end

  def install
    bin.install "gridpin"
  end

  test do
    assert_match "gridpin", shell_output("#{bin}/gridpin --version")
  end
end
