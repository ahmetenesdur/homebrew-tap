class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.13.1/whodo-Darwin-arm64.tar.gz"
      sha256 "0e7d382f8ccd081884c6a0f9b23191954cfb897e602b5b45b2ddbe86a3d56a87"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.13.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "a49056b3b24b09b02fd41e9fb09db817a01f5bbcab6ee0bc8dd39efea731fd61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.13.1/whodo-Linux-aarch64.tar.gz"
      sha256 "011a4c058aad2203394e068c07bd61a60b5fc681a6f2aee6ea3f99d96e161c76"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.13.1/whodo-Linux-x86_64.tar.gz"
      sha256 "7eab9af6922400a87100a446f58a781ef8ad03db859ff8dfcde9326c266ed917"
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
