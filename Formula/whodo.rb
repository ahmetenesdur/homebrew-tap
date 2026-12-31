class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.11.0/whodo-Darwin-arm64.tar.gz"
      sha256 "6df88ae4aef0a9efca17782476157c0e22d56741eb585b36aa063e954aa5a3c0"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.11.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "88e3d859102c7e5b87cf4e647d7179e2954d61788b87e4075aa8ab3b51c4440a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.11.0/whodo-Linux-aarch64.tar.gz"
      sha256 "72ce35ae7eb0d5c2fefd1a711bcaa71beb72747eb0aa16a506d2b8c61532bd0a"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.11.0/whodo-Linux-x86_64.tar.gz"
      sha256 "41c68c0d1e7c556820a5c04e7b6632466355554adde442d7ae2a359e5b64b192"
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
