class Whodo < Formula
  desc "Terminal dashboard for omp and Paseo agents"
  homepage "https://github.com/ahmetenesdur/whodo"
  url "https://github.com/ahmetenesdur/whodo/archive/refs/tags/v0.10.0.tar.gz"
  sha256 "f067ad2bafa2db8beea82ae5da66959e5b3fc0fa4a001d25b6578ea4d3e400dc"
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
