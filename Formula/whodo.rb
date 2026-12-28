class Whodo < Formula
  desc "See which of your AI coding agents needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.3/whodo-Darwin-arm64.tar.gz"
      sha256 "3c004670fcf12f0a3f920d6a27770d8266c459484c8207370284d3f4f57f5825"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.3/whodo-Darwin-x86_64.tar.gz"
      sha256 "6d2321db180b6e6e366aff92916ed246c50c2a4766f70df96c14601dd2ab955a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.3/whodo-Linux-aarch64.tar.gz"
      sha256 "9150358a777fc3fc2a451a67a19cf838f3fdb8a6b7df39fc11a90dcb98ea29e1"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.3/whodo-Linux-x86_64.tar.gz"
      sha256 "be4e19f4f7d1ae0451c550722fe502559c6e271d592bbb4e1fa25a575ac2bfe3"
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
