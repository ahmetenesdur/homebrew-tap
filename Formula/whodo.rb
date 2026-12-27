class Whodo < Formula
  desc "See which of your AI coding agents needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.3.1/whodo-Darwin-arm64.tar.gz"
      sha256 "8da3e968dd097cd6d6f55ec0cc9ad0d37faf2c542b8d885cc1aea715a5018330"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.3.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "a18ba0284672d4d9f9121434c89a6ca0d71e09eb070eee1cde741a79ab1fe522"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.3.1/whodo-Linux-aarch64.tar.gz"
      sha256 "358441ec4c8c15928e239c5e94a83125daf47b1bd6690e638115a68a054523e7"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.3.1/whodo-Linux-x86_64.tar.gz"
      sha256 "9a38929b899e970eb0c4e19ee9132712c6f9b6376b5a68eaa55d9767b67e8207"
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
