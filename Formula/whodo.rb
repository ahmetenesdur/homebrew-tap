class Whodo < Formula
  desc "Terminal dashboard for omp and Paseo agents"
  homepage "https://github.com/ahmetenesdur/whodo"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.0.0/whodo-Darwin-arm64.tar.gz"
      sha256 "7a4f46bb85e536efadcff9588c766e698f82463421d913d5bfd4ea38ac801dd4"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.0.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "bfcd722cac3df357e1f8fceab6551c9c865d97558ef876a4d8fa727e4d75932f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.0.0/whodo-Linux-aarch64.tar.gz"
      sha256 "61486eebfb96cca7238cd4751d589c0ee5777d7bae2295474bdb9b7399c8032b"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.0.0/whodo-Linux-x86_64.tar.gz"
      sha256 "a4997c9fb13e891912ee831ba78fe105a4f4800ac4207bb284c5b45c722cac44"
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
