class Whodo < Formula
  desc "See which of your AI coding agents needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.1/whodo-Darwin-arm64.tar.gz"
      sha256 "14fa526a640e2e9076e11a0b5ebccfc17eb442147ab720f8680ad9dc2b85f1c9"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "2582dda652f8fa653c29dfc4a6bd7db82ffa27165dc1aa02ba6370bf4f9e645d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.1/whodo-Linux-aarch64.tar.gz"
      sha256 "24910b384852a433ed994827ccbad5cc5019c49aa2780764c68d70bcf0004e7e"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.4.1/whodo-Linux-x86_64.tar.gz"
      sha256 "5d0e4de10c41dbbae2e36c966b513dcc4f07c9fd1f20df2d6ec16efda4838741"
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
