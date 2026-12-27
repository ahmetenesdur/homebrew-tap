class Whodo < Formula
  desc "See which of your AI coding agents needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.3.0/whodo-Darwin-arm64.tar.gz"
      sha256 "e94d0667558b1e2384bb85427cb0667132c3d54d70f54494944c387111964d7f"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.3.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "5a4391a9441d2393b1d9de3a7c943f4b4503530c4ce0996e0cbbd6d772f49a15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.3.0/whodo-Linux-aarch64.tar.gz"
      sha256 "842806c4fe7de2df04dfe43d4956664e5169debd98a6308d894ac91a5229005a"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.3.0/whodo-Linux-x86_64.tar.gz"
      sha256 "2c6fac21df339d5bfca2a90d968d32bc164ca5ec2c8d5690ccf03166bc32bce3"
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
