class Whodo < Formula
  desc "See what every one of your AI coding agents is doing, and which one needs you"
  homepage "https://github.com/ahmetenesdur/whodo"
  url "https://github.com/ahmetenesdur/whodo/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "7a0deb6f417090f6ddbe0f38bd871a0be2f2cdff2bc6b2aef4e9802d3508f696"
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
