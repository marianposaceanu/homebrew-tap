class KeyboardHandoff < Formula
  desc "Switch a Bluetooth Magic Keyboard between two Macs"
  homepage "https://github.com/marianposaceanu/keyboard-handoff"
  url "https://github.com/marianposaceanu/keyboard-handoff/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "ebc44717baa329b92f99d82dfc81e8961a531ef17e2832090bb67a88b3a141a0"

  depends_on macos: :sonoma

  def install
    system "./build.sh"
    libexec.install ".build/Keyboard Handoff.app"
    (bin/"keyboard-handoff").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/Keyboard Handoff.app" "$@"
    SH
  end

  test do
    app = libexec/"Keyboard Handoff.app"
    assert_path_exists app/"Contents/MacOS/keyboard-handoff-core"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
  end
end
