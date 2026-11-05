class Rz < Formula
  desc "Save and restore native Ghostty workspaces on macOS"
  homepage "https://github.com/marianposaceanu/rz"
  url "https://github.com/marianposaceanu/rz/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "d798b57174636471b73f2dc8534e93d268be9104475806cca3ee67ea4fd8f8b7"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
    libexec.install "libexec/snapshot-capture.applescript"
  end

  test do
    assert_match "rz 0.3.2", shell_output("#{bin}/rz --version")

    output = shell_output("#{bin}/rz --help")
    assert_match "rz --save NAME", output
    assert_match "rz --list [NUMBER]", output
  end
end
