class Whodo < Formula
  desc "See what your AI coding agents are doing, on one screen"
  homepage "https://github.com/ahmetenesdur/whodo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.9.1/whodo-Darwin-arm64.tar.gz"
      sha256 "4c65412823362d4682616442589df319020e4baf0f713fb389b1c706a883f7ba"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.9.1/whodo-Darwin-x86_64.tar.gz"
      sha256 "875454310ab697650b5e7a12ca8f2de6a785877383227ad54e8cf89137ad8e8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.9.1/whodo-Linux-aarch64.tar.gz"
      sha256 "ee315a7fa18d0b29fee9bb894f79814af559ffb5a849f524206e41065502126e"
    end
    on_intel do
      url "https://github.com/ahmetenesdur/whodo/releases/download/v1.9.1/whodo-Linux-x86_64.tar.gz"
      sha256 "b3562db48660a6cf5a95e71fc735728d15bbafff0777990c466b6c6793eed2d9"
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
