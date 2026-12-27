class Whodo < Formula
  desc "See which of your AI coding agents needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.2.0/whodo-Darwin-arm64.tar.gz"
      sha256 "f377b2a550f575319a35f738193d054eacc9642172bb46e99e5dbe0cbb00acbc"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.2.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "40468cef075d1a186467258d7703a938beb50ad5fb61663b295d30cbe019a242"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.2.0/whodo-Linux-aarch64.tar.gz"
      sha256 "1c6d6f06f2bdd51bfc7a7f31511b073e306d27e3b8b25142957e531f5a941413"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.2.0/whodo-Linux-x86_64.tar.gz"
      sha256 "a7039f8aa27ed8ca01e56ed347e46d3b6dc0af5721f035a73b0816eafa7c9d63"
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
