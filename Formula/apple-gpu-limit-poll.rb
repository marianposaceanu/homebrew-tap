class AppleGpuLimitPoll < Formula
  desc "Benchmark GPU wired memory limits and interpret reports on Apple silicon"
  homepage "https://github.com/marianposaceanu/apple_gpu_limit_poll"
  url "https://github.com/marianposaceanu/apple_gpu_limit_poll/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6401b9ee446e05f91e875ca8ecee9df048aadc79eda89c6b88d0360ce385b537"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "ruby"

  resource "csv" do
    url "https://rubygems.org/gems/csv-3.3.5.gem"
    sha256 "6e5134ac3383ef728b7f02725d9872934f523cb40b961479f69cf3afa6c8e73f"
  end

  def install
    ruby = formula_opt_bin("ruby")
    ENV["GEM_HOME"] = libexec
    system ruby/"gem", "install", "--local", "--no-document", resource("csv").cached_download
    libexec.install "gpu_limit_report_local.rb"
    (libexec/"poc").install "poc/interpret_gpu_limit_report.rb"
    env = { GEM_HOME: libexec, GEM_PATH: libexec }
    (bin/"gpu-limit-report").write_env_script ruby/"ruby", libexec/"gpu_limit_report_local.rb", env
    (bin/"interpret-gpu-limit-report").write_env_script ruby/"ruby", libexec/"poc/interpret_gpu_limit_report.rb", env
  end

  def caveats
    <<~EOS
      Start with gpu-limit-report --help. Running a sweep changes the GPU wired
      memory limit and requires sudo. Use interpret-gpu-limit-report to read existing reports.
    EOS
  end

  test do
    assert_match "--limits-mb", shell_output("#{bin}/gpu-limit-report --help")
    assert_match "--input", shell_output("#{bin}/interpret-gpu-limit-report --help")
  end
end
