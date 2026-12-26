class Whodo < Formula
  desc "See what every one of your AI coding agents is doing, and which one needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  url "https://github.com/ahmetenesdur/whodo/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "420dfa9d7c855b46ffd7b9633130857cb86160044320cb96ef2e6ead8dfc9973"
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
