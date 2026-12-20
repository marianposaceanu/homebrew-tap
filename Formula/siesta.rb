class Siesta < Formula
  desc "Stop idle Colima VMs with scheduled activity checks"
  homepage "https://github.com/marianposaceanu/siesta"
  url "https://github.com/marianposaceanu/siesta/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "2124a73cfd77220bec40cdea12f2923c2710c5b2ed1d9d29825e8efec6a7ed12"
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
