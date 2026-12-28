class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.0/whodo-Darwin-arm64.tar.gz"
      sha256 "795d8b342aa96cd4ddcfe960b8680d6a074402e9ecb7fa9daa3cd70f36c04c9a"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "32fda8effd898a77c4832622c2b8d7b0cc4151e55b09c5e818fc0d5c6865f888"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.0/whodo-Linux-aarch64.tar.gz"
      sha256 "594e15e5a01ba8f0b5a61ea17d9905c717ca3c95f10fb791143b9085e87873ad"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.0/whodo-Linux-x86_64.tar.gz"
      sha256 "4088697216c832ce6c3482b605ad8e312916da7f2e09fee3754c468c7e3aca3a"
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
