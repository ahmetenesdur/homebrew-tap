class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.8.0/whodo-Darwin-arm64.tar.gz"
      sha256 "e6606373d3f40c9e2d2a98272d72dfd5a510ddb60b99fb7d24d8ad8b893d28f6"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.8.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "66579607650be4f179ce0907aad603044c2e828b84e8ab1b81a406ad54ae7694"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.8.0/whodo-Linux-aarch64.tar.gz"
      sha256 "1ad311109b4f47433154aec0579466e076d7a2632d9440106a104e14da469042"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.8.0/whodo-Linux-x86_64.tar.gz"
      sha256 "d41422c321bc3d62349744ba14d794d7ad7806b5cf43be1791ba690344efcd28"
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
