class Ssap < Formula
  desc "Lightweight macOS screenshot organizer with auto-sort and tagging"
  homepage "https://github.com/linkoffate/ssap"
  url "https://github.com/linkoffate/ssap/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "1b9626cbb3375d405040998153eb3d43b65f3f3c6481b882ba6b8244eec00289"
  license "MIT"

  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/ssap"
  end

  test do
    assert_match "ssap", shell_output("#{bin}/ssap --version")
  end
end
