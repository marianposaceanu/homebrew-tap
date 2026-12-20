class Siesta < Formula
  desc "Stop idle Colima VMs with scheduled activity checks"
  homepage "https://github.com/marianposaceanu/siesta"
  url "https://github.com/marianposaceanu/siesta/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "b3c02387d79049ab751dfb30b3005a5b8819bf574af3df4d4e717428f9ba28b3"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox", "--product", "siesta"
    bin.install ".build/release/siesta"
  end

  test do
    assert_match "siesta #{version}", shell_output("#{bin}/siesta version")
    assert_match "siesta check", shell_output("#{bin}/siesta --help")
  end
end
