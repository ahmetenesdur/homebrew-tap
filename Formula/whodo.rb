class Whodo < Formula
  desc "See which of your AI coding agents needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.0/whodo-Darwin-arm64.tar.gz"
      sha256 "2216475f63d23a72b620d355c5b36c689f17bd43905c69f5767b515d0a63e9d6"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "6e669908d5551b094ebd5064db925fb72a2de86c3572fb640b234717e4dd68fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.0/whodo-Linux-aarch64.tar.gz"
      sha256 "c0e35f383af1cd46f780022b120d0abe98e207f1199e21ba7f4953bf9fc57bed"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.0/whodo-Linux-x86_64.tar.gz"
      sha256 "fd51d9b4d8be04a0131b93bfd79c638d09922da498c3db6b2ad93430cb4fdc0d"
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
