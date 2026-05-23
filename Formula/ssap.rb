class Ssap < Formula
  desc "Lightweight macOS screenshot organizer with auto-sort and tagging"
  homepage "https://github.com/linkoffate/ssap"
  url "https://github.com/linkoffate/ssap/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f33b818cc492122174b3ad9ec24964e26ae66b655df774e24c1db0b3e52e52ed"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/ssap"
  end

  def post_install
    ohai "Run 'ssap install' to set up the daemon and screenshot location"
  end

  test do
    assert_match "ssap", shell_output("#{bin}/ssap --version")
  end
end
