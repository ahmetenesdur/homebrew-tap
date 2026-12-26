class Whodo < Formula
  desc "See which of your omp and Paseo coding agents need you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.2/whodo-Darwin-arm64.tar.gz"
      sha256 "b7188ca11fb1079ebd492123cef95eaf59958db88ebe216687af812a7252abc2"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.2/whodo-Darwin-x86_64.tar.gz"
      sha256 "bfacd0755a6f005498a4ab2813542dd0042afcfa71b6492a9dcf888771eb9121"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.2/whodo-Linux-aarch64.tar.gz"
      sha256 "ab169ac8cb4225341322217916dbc4c6c84782cd329b5b1f358743551be786f6"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.2/whodo-Linux-x86_64.tar.gz"
      sha256 "0d9fa72509055735e673bc3538c048aaeff5ccfb1b6cd4ce32486698fdda26fd"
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
