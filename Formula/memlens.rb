class Memlens < Formula
  desc "Monitor macOS memory pressure, process trees and swap in the terminal"
  homepage "https://github.com/marianposaceanu/memlens"
  url "https://github.com/marianposaceanu/memlens/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "165583aa4aaa4e3bdacea5eae5b997b3e9225813fa8980a5367da83bf512867f"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    ENV.prepend_path "PATH", formula_opt_bin("rust")
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "Memlens =^.^=", shell_output("#{bin}/memlens --help")
    assert_match "invalid refresh interval", shell_output("#{bin}/memlens --interval NaN 2>&1", 1)
  end
end
