class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.9.0/whodo-Darwin-arm64.tar.gz"
      sha256 "04097f8201b0fd864505105515fba6c6c300b40ebaf39f62ceedfb4dc9786d9d"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.9.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "dd39f7d2719f380931ab12c015a81d403712d65667b0f68730a533f25dbc7ebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.9.0/whodo-Linux-aarch64.tar.gz"
      sha256 "3870855453411525a3252e65d44c5370fc32930eaee21c31f775159a6a837510"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.9.0/whodo-Linux-x86_64.tar.gz"
      sha256 "335928c51f1389b74d5c6e761b4aa061c28fdac00ffb3d38d3c90e0bec2f300e"
    end
  end

  def install
    bin.install "whodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whodo --version")
    ENV["XDG_CONFIG_HOME"] = testpath
    system bin/"whodo", "--init-config"
    assert_path_exists testpath/"whodo/config.ini"
  end
end
