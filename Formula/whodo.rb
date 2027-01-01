class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.13.0/whodo-Darwin-arm64.tar.gz"
      sha256 "40af6896c3cba88bf8cc1df8031a035f9ee29877aa46c45060fc0b5a3eeb111a"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.13.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "64fe6e21ee32258fdaefc743a755df62d2b16903c5078c03b48c4661cc9b20fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.13.0/whodo-Linux-aarch64.tar.gz"
      sha256 "8f3528f528d435597cc577e37623d191b40a7b16b2c95a90f08cfa175318909b"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.13.0/whodo-Linux-x86_64.tar.gz"
      sha256 "6da832018cf516195a796d72dfe849f1cc6629797937384271f40e9b7a18b1cc"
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
