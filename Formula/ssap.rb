class Ssap < Formula
  desc "Lightweight macOS screenshot organizer with auto-sort and tagging"
  homepage "https://github.com/linkoffate/ssap"
  url "https://github.com/linkoffate/ssap/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER"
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
