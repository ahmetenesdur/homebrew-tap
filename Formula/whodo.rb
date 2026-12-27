class Whodo < Formula
  desc "See which of your AI coding agents needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.2.1/whodo-Darwin-arm64.tar.gz"
      sha256 "eff456d411ab6930a6779837fefef2d3d163e9a76ea60c553bebe10247995c5a"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.2.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "3ad7af11fe7450bd3f03b8eba8b830d0783cb0799083d07d8f84bfe0adf1b44e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.2.1/whodo-Linux-aarch64.tar.gz"
      sha256 "65566cf257937aeb4b98d71b359644349af88284cd3003a8694585750f2a0fe8"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.2.1/whodo-Linux-x86_64.tar.gz"
      sha256 "4feb9bafb5aeb73e602accbbfd327219a482bf6ddc443648bef89efb3e223a85"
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
