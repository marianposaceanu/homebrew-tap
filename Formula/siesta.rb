class Siesta < Formula
  desc "Stop idle Colima VMs with scheduled activity checks"
  homepage "https://github.com/marianposaceanu/siesta"
  url "https://github.com/marianposaceanu/siesta/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "997f1bbf909d3a12721aec95cd0dbe7d35999236f83a80aad896cfbe5d2076a5"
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
