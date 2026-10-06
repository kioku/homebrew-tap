class Aperture < Formula
  desc "Dynamic CLI generator for OpenAPI specifications"
  homepage "https://github.com/kioku/aperture"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v0.2.0/aperture-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ffaf55164b13f72064f40fdb1a8bc666bba89f91506f1ee727f2e72c4de98895"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v0.2.0/aperture-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "e779dd3ffbfa76cb132fcbc8d57e1d89ae542d828c5f554cdaa7fabe5f6cc286"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v0.2.0/aperture-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a685771b84ace28914d3c7ca983f7940819d1bdcfac7e6d0088c3c3ac0778f08"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v0.2.0/aperture-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "52b98d177ca8014e02aa073a2acfea382f6d56327a5e8b99038678233dd5ad85"
    end
  end

  def install
    bin.install "aperture"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aperture --version")
  end
end
