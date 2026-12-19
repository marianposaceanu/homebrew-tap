class AvifConverter < Formula
  desc "Batch convert images to AVIF with fast and SSIM search modes"
  homepage "https://github.com/marianposaceanu/avif-converter"
  url "https://github.com/marianposaceanu/avif-converter/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6970e0c597546e27405c7454b08bef64aa4dbb127e982d793b312d0b1b922ffc"

  depends_on "imagemagick"
  depends_on "libavif"
  depends_on :macos
  depends_on "ruby"

  def install
    libexec.install "to_avif.rb"
    (bin/"avif-converter").write_env_script formula_opt_bin("ruby")/"ruby", libexec/"to_avif.rb",
      PATH: "#{formula_opt_bin("libavif")}:#{formula_opt_bin("imagemagick")}:$PATH"
  end

  test do
    cp test_fixtures("test.png"), testpath
    system bin/"avif-converter", testpath, "--fast"
    assert_path_exists testpath/"test.avif"
  end
end
