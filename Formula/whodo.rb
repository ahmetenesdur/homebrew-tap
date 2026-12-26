class Whodo < Formula
  desc "See which of your omp and Paseo coding agents is waiting for you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.0/whodo-Darwin-arm64.tar.gz"
      sha256 "256b76245748e296922416cd72a544b895fad9031ce0e01b60a5feba8d2155c8"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "75209354ae293525a83a80e670cdf6cf770e9b3bfbbe8c8fb2c1de2c1860d55c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.0/whodo-Linux-aarch64.tar.gz"
      sha256 "cfa7888c7b477acce4ee8b445658c947b71b38cfdcfeba7b728f7a4c2b0c3510"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.1.0/whodo-Linux-x86_64.tar.gz"
      sha256 "cf7d4d4ce13a6b97a68cecaa3f4b115af08d58708ccbc9fa1edbf72c3656bfed"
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
