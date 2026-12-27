class Whodo < Formula
  desc "See which of your AI coding agents needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.2/whodo-Darwin-arm64.tar.gz"
      sha256 "196bb3b432b839595d976387a3115787578b4085800cbccf050a79e0c4648442"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.2/whodo-Darwin-x86_64.tar.gz"
      sha256 "a4be3cff14104e5995805de7449b32d205b0f32014af3ccdbabb1b13553b4515"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.2/whodo-Linux-aarch64.tar.gz"
      sha256 "266bc627aead2747a56cce92cee7523262dbd311702455e94a3f7f0917961a8e"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.2/whodo-Linux-x86_64.tar.gz"
      sha256 "ef0f56f4015b8beb92848b783ab3c34caec844ee9d77e4d36906e4fda875817a"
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
