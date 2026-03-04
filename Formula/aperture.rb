class Aperture < Formula
  desc "Dynamic CLI generator for OpenAPI specifications"
  homepage "https://github.com/kioku/aperture"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v0.1.9/aperture-v0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "270138beac59a41b82fadd8387342da6817f6ff0f94e0bbacacd2958d2636fd2"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v0.1.9/aperture-v0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "87fa5b198fdc287b5cd0003f91e85d4b07661d269931645beec6bf7da95b8155"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kioku/aperture/releases/download/v0.1.9/aperture-v0.1.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9ea9c8fa9bfe8c619bf17901f31afb88fd7c9683b7e749d5a7f954f6a23bca6"
    end
    on_arm do
      url "https://github.com/kioku/aperture/releases/download/v0.1.9/aperture-v0.1.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "53d50b42bc86dc62ca7c39faeae23aedbdf0cbd5a4398b6c72f8bbaf60305e9c"
    end
  end

  def install
    bin.install "aperture"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aperture --version")
  end
end
