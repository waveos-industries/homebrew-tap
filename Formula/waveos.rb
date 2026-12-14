class Waveos < Formula
  desc "Local-first control plane for AI coding agents"
  homepage "https://github.com/waveos-industries/waveos"
  url "https://github.com/waveos-industries/waveos/releases/download/v0.1.0/waveos-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "7907d1e857b329c094ba8bcb64bf5f1a204f1d2ed6b4983518883bdc71c9e8b4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/waveos-industries/waveos/releases/download/v0.1.0/waveos-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abfdcb637991ac59c4f35235aeb608ed869d45a6caa9d8b61dd7d1ef53959c89"
    end
  end

  def install
    bin.install "wave", "wave-daemon"
  end

  test do
    assert_equal "wave #{version}", shell_output("#{bin}/wave --version").strip
    assert_equal "wave-daemon #{version}", shell_output("#{bin}/wave-daemon --version").strip
  end
end
