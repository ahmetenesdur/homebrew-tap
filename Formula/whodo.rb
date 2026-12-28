class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.5.0/whodo-Darwin-arm64.tar.gz"
      sha256 "a8492ac96eec38913742913d5c19498c026ebbc6e996f2eb603928a3e3303c9c"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.5.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "146ae296b603151af252c4bf4b3fa54f04140f0676c3263c24016c242ef220cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.5.0/whodo-Linux-aarch64.tar.gz"
      sha256 "3144f2157bf04271c33c5c8be825c3811d37c28d639cb0591172791d42d001bf"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.5.0/whodo-Linux-x86_64.tar.gz"
      sha256 "27100e05c56a2e55d6cee15a04f27dd848e52b9ba5b3872dd80570f48ca9339f"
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
