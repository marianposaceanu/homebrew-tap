class Siesta < Formula
  desc "Stop idle Colima VMs from an hourly launchd agent; nothing stays resident"
  homepage "https://github.com/marianposaceanu/siesta"
  url "https://github.com/marianposaceanu/siesta/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "68e8f516586d9636fe617c543acbe101e32cf118c28ec3a6e5980f5dad0a8467"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox", "--product", "siesta"
    bin.install ".build/release/siesta"
  end

  test do
    assert_match "siesta #{version}", shell_output("#{bin}/siesta version")
    assert_match "siesta check", shell_output("#{bin}/siesta help")
  end
end
