class PhotosCleaner < Formula
  desc "Compress SDR videos and verify metadata in Apple Photos"
  homepage "https://github.com/marianposaceanu/photos_cleaner"
  url "https://github.com/marianposaceanu/photos_cleaner/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "deb14f41c6e8d4f7a803ed063342e731de7f378acc0e73c163d0c1b344770320"

  depends_on "ffmpeg"
  depends_on :macos
  depends_on "ruby"

  resource "sqlite3" do
    on_arm do
      url "https://rubygems.org/gems/sqlite3-2.10.2-arm64-darwin.gem"
      sha256 "5b0d235ea037e6dcd1b8387a19d73be571917db9f93044d35741cf933a21a37d"
    end
    on_intel do
      url "https://rubygems.org/gems/sqlite3-2.10.2-x86_64-darwin.gem"
      sha256 "fd2c67b49d313031af112e172c83ab321681a2b4996bf882eefac50be7bea08f"
    end
  end

  def install
    ruby = formula_opt_bin("ruby")
    ENV["GEM_HOME"] = libexec
    system ruby/"gem", "install", "--local", "--no-document", resource("sqlite3").cached_download
    # The packaged command uses its private gem directory instead of the source checkout's bundle.
    inreplace "bin/photos-cleaner", %r{^(ENV\["BUNDLE_GEMFILE"\]|require "bundler/setup").*$}, ""
    libexec.install "bin", "lib"
    (bin/"photos-cleaner").write_env_script ruby/"ruby", libexec/"bin/photos-cleaner",
      GEM_HOME: libexec, GEM_PATH: libexec, PATH: "#{formula_opt_bin("ffmpeg")}:$PATH"
  end

  test do
    assert_match "photos-cleaner encode", shell_output("#{bin}/photos-cleaner --help")
    ffmpeg = formula_opt_bin("ffmpeg")/"ffmpeg"
    assert_match "libx265", shell_output("#{ffmpeg} -hide_banner -encoders")
    assert_match "libvmaf", shell_output("#{ffmpeg} -hide_banner -filters")
  end
end
