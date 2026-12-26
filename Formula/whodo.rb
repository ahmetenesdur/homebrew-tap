class Whodo < Formula
  desc "Shows which of your coding agents in omp and Paseo is waiting for you"
  homepage "https://github.com/ahmetenesdur/whodo"
  url "https://github.com/ahmetenesdur/whodo/archive/refs/tags/v0.9.1.tar.gz"
  sha256 "86df40eccca5f96eb16ddbe7b75190b601c579ca13e2f6ee71c4bc440dfab1a2"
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
