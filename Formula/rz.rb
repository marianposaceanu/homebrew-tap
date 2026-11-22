class Rz < Formula
  desc "Save and restore native Ghostty workspaces on macOS"
  homepage "https://github.com/marianposaceanu/rz"
  url "https://github.com/marianposaceanu/rz/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "f988bc24518effe08d62928dbe8a70393a67d6f83847d567f2f20448332fa5bf"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
    libexec.install "libexec/snapshot-capture.applescript"
  end

  def caveats
    <<~EOS
      To enable Pi session restoration, run:
        rz --install-pi-extension
      Then run /reload in already-open Pi terminals, or restart Pi.
    EOS
  end

  test do
    assert_match "rz 0.4.0", shell_output("#{bin}/rz --version")

    output = shell_output("#{bin}/rz --help")
    assert_match "rz --save NAME", output
    assert_match "rz --list [NUMBER]", output
    assert_match "rz --install-pi-extension", output

    ENV["PI_CODING_AGENT_DIR"] = (testpath/"pi-agent").to_s
    system bin/"rz", "--install-pi-extension"
    assert_path_exists testpath/"pi-agent/extensions/rz-session-tracker.ts"
  end
end
