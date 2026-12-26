class Whodo < Formula
  desc "Shows which of your coding agents in omp and Paseo is waiting for you"
  homepage "https://github.com/ahmetenesdur/whodo"
  url "https://github.com/ahmetenesdur/whodo/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "055e301e8f456ccd14a2f382f489d00455fbb92b63240fb29622ccd09ff7a4ff"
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
