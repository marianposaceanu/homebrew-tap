class Siesta < Formula
  desc "Stop idle Colima VMs from an hourly launchd agent; nothing stays resident"
  homepage "https://github.com/marianposaceanu/siesta"
  url "https://github.com/marianposaceanu/siesta/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "035cd34a4972694068f69e5a2d644ad6912868ea97aa39e44d2306dae82dc5b1"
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
