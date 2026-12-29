class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.2/whodo-Darwin-arm64.tar.gz"
      sha256 "12166607e8b407b6ede75afe542a69a8d20858a051157c9822f13be3d577b209"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.2/whodo-Darwin-x86_64.tar.gz"
      sha256 "5fe03ddcb9a7ebb65e109b642b9b481f8faf312d2dcac3f310ae1c94d82f84b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.2/whodo-Linux-aarch64.tar.gz"
      sha256 "c09e25c3538fed1ff51bd4212d70529cff826268067b265205d6b0d6331bbf7f"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.7.2/whodo-Linux-x86_64.tar.gz"
      sha256 "fa56a1b3a1a597beecebfb7ff76966c2f0cf9a5adf76abc727d794a1924110f0"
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
