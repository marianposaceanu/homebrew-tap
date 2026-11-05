class Siesta < Formula
  desc "Stop idle Colima VMs from an hourly launchd agent; nothing stays resident"
  homepage "https://github.com/marianposaceanu/siesta"
  url "https://github.com/marianposaceanu/siesta/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "a681593daa16a053f83156e3ed1cd71712c5d3c8e0e0d9b1d21a8ecf0bbab567"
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
