class Rz < Formula
  desc "Save and restore native Ghostty workspaces on macOS"
  homepage "https://github.com/marianposaceanu/rz"
  url "https://github.com/marianposaceanu/rz/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "635ec658cbd5d2784458ce5b33cecaa5744129984e12b453cb3a2025c7aefc4b"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
    libexec.install "libexec/snapshot-capture.applescript"
  end

  def caveats
    <<~EOS
      New snapshots preserve split geometry and use fast LZ4 scrollback compression.
      Grant your terminal Accessibility permission to capture and resize panes.

      To enable Pi session restoration, run:
        rz --install-pi-extension
      Then run /reload in already-open Pi terminals, or restart Pi.
    EOS
  end

  test do
    assert_match "rz 0.5.1", shell_output("#{bin}/rz --version")

    output = shell_output("#{bin}/rz --help")
    assert_match "rz --save NAME", output
    assert_match "rz --list [NUMBER]", output
    assert_match "rz --install-pi-extension", output

    ENV["PI_CODING_AGENT_DIR"] = (testpath/"pi-agent").to_s
    assert_match "RZ v0.5.1", shell_output("#{bin}/rz --install-pi-extension")
    assert_path_exists testpath/"pi-agent/extensions/rz-session-tracker.ts"

    scrollback = testpath/"history.txt.lz4"
    scrollback.binwrite(["04224d186440a70e000080727a207363726f6c6c6261636b0a0000000057759989"].pack("H*"))
    assert_equal "rz scrollback\n", shell_output("#{bin}/rz --replay-scrollback #{scrollback}")

    plain = testpath/"history.txt"
    plain.write "legacy scrollback\n"
    assert_equal "legacy scrollback\n", shell_output("#{bin}/rz --replay-scrollback #{plain}")
  end
end
