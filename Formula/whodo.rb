class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.6.0/whodo-Darwin-arm64.tar.gz"
      sha256 "7d5a6b0e34fcc4e0b01a2981f5dccc10a1a4a1adc1e3b6f2d4e0920f2ca58aae"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.6.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "97e1ee9832ccfa45cdafec3e50c060c65e7f71da22d73dea447ecabc98cf392f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.6.0/whodo-Linux-aarch64.tar.gz"
      sha256 "f0d748bd943cf3f1a900c20cea169bbe9d75bf504a39cb4f95df5a677c6f9860"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.6.0/whodo-Linux-x86_64.tar.gz"
      sha256 "5a9ed019678b6d5ee92e5f2e07b212dc370f572fc52a70d4af5b482b3506c4c4"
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
