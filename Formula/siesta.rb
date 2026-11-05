class Siesta < Formula
  desc "Stop idle Colima VMs from an hourly launchd agent; nothing stays resident"
  homepage "https://github.com/marianposaceanu/siesta"
  url "https://github.com/marianposaceanu/siesta/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "60cc6a75a3ef939b1863952d56164e32395dfd1336dac646645ace910fd1b4a6"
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
