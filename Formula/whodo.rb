class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.1/whodo-Darwin-arm64.tar.gz"
      sha256 "2850603b4cdc1e39f4b659e524e3a91410c77b8ebf603b3d8fde430b77d31f13"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "468f783bc5cf9fd217e07d7ec2335f534f09c63e56bfb869d3a4af117646c583"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.1/whodo-Linux-aarch64.tar.gz"
      sha256 "5953a152e97f91025b9670c1cba780e060e33267d1d33039b9f8882f196d6e29"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.1/whodo-Linux-x86_64.tar.gz"
      sha256 "f065bba0b6ca25fa58d2eaa4ba05c1d9d06be4982764ec8456e47f2941192a4c"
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
