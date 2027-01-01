class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.14.0/whodo-Darwin-arm64.tar.gz"
      sha256 "1487ff58588f62518f90e819acb24da7cbeec93d2392eef0af3ce5091bf86636"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.14.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "5ec6ed3ada11a153457d7834775e205ea545017c76c35327ad18941b109edc91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.14.0/whodo-Linux-aarch64.tar.gz"
      sha256 "e4737986d2ea06b36ae4400004d20ff5e7cb11764500489ec92233a15ccf6554"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.14.0/whodo-Linux-x86_64.tar.gz"
      sha256 "4aca17c63d2836215874e561388d347c269ae1ec91626ac30768167d82674a13"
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
