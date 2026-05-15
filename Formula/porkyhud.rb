class Porkyhud < Formula
  include Language::Python::Shebang

  desc "Terminal-first Apple Silicon system HUD for macOS"
  homepage "https://github.com/Mengjiehasaheart/PorkyHUD"
  url "https://github.com/Mengjiehasaheart/PorkyHUD/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "eec9060dca3cdc5e58bb24f72a58208905a5f6e87df5deb3cd3cf74ec3d8ba1e"
  license "MIT"
  head "https://github.com/Mengjiehasaheart/PorkyHUD.git", branch: "main"

  depends_on :macos
  depends_on "python@3.14"

  def install
    bin.install "porkyhud.py" => "porkyhud"
    rewrite_shebang detected_python_shebang, bin/"porkyhud"

    pkgshare.install "PorkyHUD.command"
    pkgshare.install "assets" if (buildpath/"assets").directory?
  end

  test do
    assert_match "PorkyHUD 0.1.1", shell_output("#{bin}/porkyhud --version")
    assert_match "--snapshot", shell_output("#{bin}/porkyhud --help")
  end
end
