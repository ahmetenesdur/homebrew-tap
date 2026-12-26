class Whodo < Formula
  desc "See what every one of your AI coding agents is doing, and which one needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  url "https://github.com/ahmetenesdur/whodo/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "a3026d072efd0134c13ee33f3833ca52230e2b919f124d29d702ae0e0abd4a96"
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
