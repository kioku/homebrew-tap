class Aperture < Formula
  desc "Dynamic CLI generator for OpenAPI specifications"
  homepage "https://github.com/kioku/aperture"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v0.1.8/aperture-v0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "3d3f993107f63ef50d10830a85232027b0ef0799b6fbab99c36f317742516fc3"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v0.1.8/aperture-v0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "9a2632e1714f45c431c7804ba03323600e758df4b93218460071d97869c427eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v0.1.8/aperture-v0.1.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef3600ec46261b8318882fb678fb95ff4b855e07340974ad12e454bb52c9f216"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v0.1.8/aperture-v0.1.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9985195afbf618b3db0befe29b9f3eadd1b3e3f9413f7c042f849a3acd70aee"
    end
  end

  def install
    bin.install "aperture"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aperture --version")
  end
end
