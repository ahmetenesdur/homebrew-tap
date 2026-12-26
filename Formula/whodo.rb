class Whodo < Formula
  desc "See which of your omp and Paseo coding agents need you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.1/whodo-Darwin-arm64.tar.gz"
      sha256 "777c05b6a0e111d6d2b25198067778fede48aef987bbddbc6eec217ea84ec8f8"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "eb9da27a1d5658da0b841bfc0e4894cbbbf0851373884493224e9d13752fbd63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.1/whodo-Linux-aarch64.tar.gz"
      sha256 "77ae52ea202fe34b46dc96e80fba916a978d41877027e84f7adbf9bf19e527fe"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.1/whodo-Linux-x86_64.tar.gz"
      sha256 "7dde3e16cd367b4687808b8e30117a25ce210fcac81e2e94260dee4c22bc73ca"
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
