class MacosSwapwho < Formula
  desc "Inspect macOS swap, memory churn and Safari tab memory"
  homepage "https://github.com/marianposaceanu/macos-swapwho"
  url "https://github.com/marianposaceanu/macos-swapwho/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "47ea4f64e6abc58af273e40e8e2931429aef8a362a6f51b9eb021dda5e6f9563"

  depends_on :macos
  depends_on "ruby"

  resource "ascii_chart" do
    url "https://rubygems.org/gems/ascii_chart-0.2.0.gem"
    sha256 "2d8eefdbc1ebc39504e4ff319685b2b65ac3271aabb8e2a59e7f911fe8376413"
  end

  def install
    ruby = formula_opt_bin("ruby")
    ENV["GEM_HOME"] = libexec
    system ruby/"gem", "install", "--local", "--no-document", resource("ascii_chart").cached_download
    libexec.install "lib", *Dir["*.rb"]
    %w[swapwho swapchurn tabreport].each do |tool|
      (bin/tool).write_env_script ruby/"ruby", libexec/"#{tool}.rb", GEM_HOME: libexec, GEM_PATH: libexec
    end
  end

  test do
    %w[swapwho swapchurn tabreport].each do |tool|
      assert_match "usage: #{tool}", shell_output("#{bin}/#{tool} --help")
    end
    assert_match "swap", shell_output("#{bin}/swapchurn --once").downcase
  end
end
