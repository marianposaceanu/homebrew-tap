class ColimaSiesta < Formula
  desc "Stop idle Colima VMs with scheduled activity checks"
  homepage "https://github.com/marianposaceanu/colima-siesta"
  url "https://github.com/marianposaceanu/colima-siesta/archive/refs/tags/v0.4.3.tar.gz"
  sha256 "25410ede51ef62c3c99a667b61e7ab2131a635b4d2792dd2cccc029c4d2cec0f"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox", "--product", "siesta"
    bin.install ".build/release/siesta"
  end

  test do
    assert_match "siesta #{version}", shell_output("#{bin}/siesta version")
    help = shell_output("#{bin}/siesta --help")
    assert_match "Colima Siesta #{version}", help
    assert_match "siesta check", help
  end
end
