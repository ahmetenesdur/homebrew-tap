class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.10.0/whodo-Darwin-arm64.tar.gz"
      sha256 "1de79fa1f571f60e68828dfb4f3b9c98d904739c302497531fdf92f736a1bc03"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.10.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "b7480d51dd514af1e4b66349656d70531bede4d5f50c224c7df73b74a47cb603"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.10.0/whodo-Linux-aarch64.tar.gz"
      sha256 "b6eb039a877bc9ba999c493e12747b8ae9750ac770432f7b131d928a0443f9ab"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.10.0/whodo-Linux-x86_64.tar.gz"
      sha256 "690a2e98558a0f3d32b9939aac1d7240f1e4526eb7d95caa4842d6b7e653aafc"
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
