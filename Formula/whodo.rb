class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.11.1/whodo-Darwin-arm64.tar.gz"
      sha256 "bf8bb260036d587b518d4cec05ced8de8545113b62f34fb7be64623baa70d275"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.11.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "0f487e7f490e5e23ed109416afea365c035ea93dc3f2041ba36efe21999c49cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.11.1/whodo-Linux-aarch64.tar.gz"
      sha256 "c538501c6e4a7106331ed9e224b00f33655d4fe762647cadf69a17bbe0c3ce78"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.11.1/whodo-Linux-x86_64.tar.gz"
      sha256 "39ca40bd47aebe0178a76239ff5bdd18dffbad2d1be7329bf8b0dba4e5572607"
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
