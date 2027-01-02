class Whodo < Formula
  desc "See which of your AI coding agents needs you, and what the others are doing"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.15.0/whodo-Darwin-arm64.tar.gz"
      sha256 "1fbb20d972684265be14695813297a65a5df139e9cf0f6dae05a168527c1e9af"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.15.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "6bd4a4c45c6173efef35a9477aaecbcb3ab1fee061ca0f429fa52132bb3f2df2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.15.0/whodo-Linux-aarch64.tar.gz"
      sha256 "22a333257be4600b8b26908c7a811fcb1f92d4ce24c55abb74a64064961e4d81"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.15.0/whodo-Linux-x86_64.tar.gz"
      sha256 "03b6bae49029b46c2fa8b71fb63d82de0e2672fb1221f75c98470d24c3d9235e"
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
