class Whodo < Formula
  desc "Shows which of your coding agents in omp and Paseo is waiting for you"
  homepage "https://github.com/ahmetenesdur/whodo"
  url "https://github.com/ahmetenesdur/whodo/archive/refs/tags/v0.9.2.tar.gz"
  sha256 "d177d4f2870b0f979b36b99d4c9cb02f6c8f2f41729e3fd87828f6dfd7537b50"
  license "MIT"

  uses_from_macos "python"

  def install
    bin.install "whodo.py" => "whodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whodo --version")
    ENV["XDG_CONFIG_HOME"] = testpath
    system bin/"whodo", "--init-config"
    assert_path_exists testpath/"whodo/config.ini"
  end
end
