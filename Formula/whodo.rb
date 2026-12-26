class Whodo < Formula
  desc "See what every one of your AI coding agents is doing, and which one needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  url "https://github.com/ahmetenesdur/whodo/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "cf004203a4be7fae8a741415066ad7a3867f225bf2d3ee225bd07850a3ab1383"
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
