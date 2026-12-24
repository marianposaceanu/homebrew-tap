class Rz < Formula
  desc "Save and restore native Ghostty workspaces on macOS"
  homepage "https://github.com/marianposaceanu/rz"
  url "https://github.com/marianposaceanu/rz/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "c6e5b5826746d513e7dd78c0813f8b53128d441d9cbd5ebe5c049bd2f01f6601"
  license "MIT"

  depends_on "lz4" => :build
  depends_on "ruby" => :build
  depends_on :macos

  resource "spinel" do
    url "https://github.com/matz/spinel/releases/download/2026.12.22.1/spinel-2026.12.22.1.tar.xz"
    sha256 "25275d5aa3a71d3e6bee31b15479a54b2de46ad42e839c0ff033ce3a70b4d8ac"
  end

  def install
    # Spinel's table generator requires Prism, which macOS system Ruby lacks.
    ENV.prepend_path "PATH", formula_opt_bin("ruby")
    resource("spinel").stage buildpath/"spinel"
    system "make", "-C", "spinel"
    system "make", "install", "PREFIX=#{prefix}",
                              "SPINEL=#{buildpath}/spinel/bin/spinel",
                              "LZ4_PREFIX=#{formula_opt_prefix("lz4")}"
  end

  def caveats
    <<~EOS
      Run rz for help or rz --list to inspect snapshots.
      Use rz --dry-run to preview the newest snapshot before restoring.
      Use rz --restore to replace open windows or rz --keep-existing to keep them.

      Saving and --keep-existing require Ghostty 1.4 or newer with macos-applescript = true.
      Grant your terminal Accessibility permission to capture and resize panes.

      To enable Pi session restoration, run rz --install-pi-extension.
      Then run /reload in already-open Pi terminals, or restart Pi.
    EOS
  end

  test do
    assert_match "rz #{version}", shell_output("#{bin}/rz --version")

    ENV["RZ_STATE_DIR"] = (testpath/"state").to_s
    output = shell_output("#{bin}/rz --help")
    assert_equal output, shell_output(bin/"rz")
    assert_match "--save <NAME>", output
    assert_match "--list [<NUMBER>]", output
    assert_match "--install-pi-extension", output
    refute_match "--ui", output
    assert_match "--restore", output

    assert_match "No snapshots found", shell_output("#{bin}/rz --list")
    assert_match "CLEANUP PREVIEW", shell_output("#{bin}/rz --clean --dry-run")

    ENV["PI_CODING_AGENT_DIR"] = (testpath/"pi-agent").to_s
    assert_match "RZ v#{version}", shell_output("#{bin}/rz --install-pi-extension")
    assert_path_exists testpath/"pi-agent/extensions/rz-session-tracker.ts"

    scrollback = testpath/"history.txt.lz4"
    scrollback.binwrite(["04224d186440a70e000080727a207363726f6c6c6261636b0a0000000057759989"].pack("H*"))
    assert_equal "rz scrollback\n", shell_output("#{bin}/rz --replay-scrollback #{scrollback}")

    plain = testpath/"history.txt"
    plain.write "legacy scrollback\n"
    assert_equal "legacy scrollback\n", shell_output("#{bin}/rz --replay-scrollback #{plain}")
  end
end
