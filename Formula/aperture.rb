class Aperture < Formula
  desc "Dynamic CLI generator for OpenAPI specifications"
  homepage "https://github.com/kioku/aperture"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v#{version}/aperture-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_INTEL_MAC"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v#{version}/aperture-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_ARM_MAC"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v#{version}/aperture-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_INTEL_LINUX"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v#{version}/aperture-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_ARM_LINUX"
    end
  end

  def install
    bin.install "aperture"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aperture --version")
  end
end
