class Whodo < Formula
  desc "See which of your AI coding agents needs you, and what the others are doing"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.15.1/whodo-Darwin-arm64.tar.gz"
      sha256 "1a2481b0668b68f25d921af21cc90f60a1a4be10c0de4f13c726b5c837138c17"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.15.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "21f80bdd4c1e4df1ddeb6a4083c7e3a7cdaa0eaa78306a31c41f8947679afd67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.15.1/whodo-Linux-aarch64.tar.gz"
      sha256 "e68e13b298b491d801501f47455eb94121ac5f22cbe8507718b46eccadf28e7b"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.15.1/whodo-Linux-x86_64.tar.gz"
      sha256 "ee9b4a3624aba6cb243505f7712512a18748d17711e0b8a0f75b8ce2d9fcad65"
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
