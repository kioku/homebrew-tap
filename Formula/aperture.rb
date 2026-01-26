class Aperture < Formula
  desc "Dynamic CLI generator for OpenAPI specifications"
  homepage "https://github.com/kioku/aperture"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v0.1.7/aperture-v0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "f024ddab86f4cca7b4be383e2b290c17c9d2f7060954839edb49858cef1b6132"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v0.1.7/aperture-v0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "9cf6b808b63126deec4d5813eb81fdf9e11ec658061d3991a884566ed14f2714"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v0.1.7/aperture-v0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d6ca05d487f9af0affcb5ba89243fe25689aad918d23fe80f406bf823b8b75a"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v0.1.7/aperture-v0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5184f9ea4d7b7f3b8af108f3e361ad7f1db18a2040b6504746715235c558961"
    end
  end

  def install
    bin.install "aperture"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aperture --version")
  end
end
