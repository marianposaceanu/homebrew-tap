class Rz < Formula
  desc "Save and restore native Ghostty workspaces on macOS"
  homepage "https://github.com/marianposaceanu/rz"
  url "https://github.com/marianposaceanu/rz/archive/refs/tags/v0.6.3.tar.gz"
  sha256 "53171e8f255ac18dbe4dbf3e1ff363c09fa1e54385f50e676119cc2f5cc7c841"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
    libexec.install "libexec/snapshot-capture.applescript"
  end

  def caveats
    <<~EOS
      Run rz to open the interactive workspace and storage manager.
      Use rz --restore to restore the newest snapshot directly.
      New snapshots preserve split geometry and use fast LZ4 scrollback compression.
      Grant your terminal Accessibility permission to capture and resize panes.

      To enable Pi session restoration, run:
        rz --install-pi-extension
      Then run /reload in already-open Pi terminals, or restart Pi.
    EOS
  end

  test do
    assert_match "rz 0.6.3", shell_output("#{bin}/rz --version")

    output = shell_output("#{bin}/rz --help")
    assert_match "--save <NAME>", output
    assert_match "--list [<NUMBER>]", output
    assert_match "--install-pi-extension", output
    assert_match "--ui", output
    assert_match "--restore", output

    ENV["RZ_STATE_DIR"] = (testpath/"state").to_s
    assert_match "No snapshots found", shell_output("#{bin}/rz --list")
    assert_match "interactive terminal", shell_output("#{bin}/rz 2>&1", 1)
    assert_match "interactive terminal", shell_output("#{bin}/rz --ui 2>&1", 1)

    ENV["PI_CODING_AGENT_DIR"] = (testpath/"pi-agent").to_s
    assert_match "RZ v0.6.3", shell_output("#{bin}/rz --install-pi-extension")
    assert_path_exists testpath/"pi-agent/extensions/rz-session-tracker.ts"

    scrollback = testpath/"history.txt.lz4"
    scrollback.binwrite(["04224d186440a70e000080727a207363726f6c6c6261636b0a0000000057759989"].pack("H*"))
    assert_equal "rz scrollback\n", shell_output("#{bin}/rz --replay-scrollback #{scrollback}")

    plain = testpath/"history.txt"
    plain.write "legacy scrollback\n"
    assert_equal "legacy scrollback\n", shell_output("#{bin}/rz --replay-scrollback #{plain}")
  end
end
