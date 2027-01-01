class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.12.0/whodo-Darwin-arm64.tar.gz"
      sha256 "85eb85890eda855b51cab633be13a6f7b6f27a84f4a66956451f6ea8eb77a4b7"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.12.0/whodo-Darwin-x86_64.tar.gz"
      sha256 "5d420abcabd6bf774cbfdd397cf06e116e3229ad20b2af4e7201cd63c2d3dec2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.12.0/whodo-Linux-aarch64.tar.gz"
      sha256 "e959ca0033a430961563970e9a296d34840caec2801dc5c950efa2bc6b08c534"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.12.0/whodo-Linux-x86_64.tar.gz"
      sha256 "8da6c99c9936169f35e55c450f4b433a95d95a59f0a0a768b2d18188e00ffaa7"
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
