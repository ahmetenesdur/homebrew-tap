class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.6.1/whodo-Darwin-arm64.tar.gz"
      sha256 "f77b402ff5f7fc039e88149c0e395d594d603b97126eb8657ab5e0e7e4bd7cf7"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.6.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "7b9506096baa632055f9e909181a8909331a59cf76db12ed8074a7dda13c5c7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.6.1/whodo-Linux-aarch64.tar.gz"
      sha256 "142bed77c55c1249e261f4fa2d140c587ad78bb22b96f84e19e6df527b12bd6a"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.6.1/whodo-Linux-x86_64.tar.gz"
      sha256 "323e2f28037203445037ffd730cc039614d5e3bcab1f93988cfd2036ff64ca1e"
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
