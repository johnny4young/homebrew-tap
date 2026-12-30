class Relevo < Formula
  desc "Multi-account AI session manager and workspace panels for Herdr Desktop"
  homepage "https://github.com/johnny4young/herdr-relevo"
  url "https://github.com/johnny4young/herdr-relevo/releases/download/v0.33.0/herdr-relevo-0.33.0.tar.gz"
  sha256 "45f8aff6230fc88d51980f6e483adfecb9a3e5b1455734e18e98aeff0ca2fdff"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    libexec.install ".nvmrc" if File.exist?(".nvmrc")
    (bin/"relevo").write_env_script libexec/"scripts/relevo.mjs",
      PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  def caveats
    <<~EOS
      Run `relevo install` once to add Relevo to Herdr Desktop. After `brew upgrade`, Relevo updates itself there.
      Run `relevo doctor` to check prerequisites and optional community mods.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/relevo --version").strip
    app_home = testpath/"herdr-app"
    app_home.mkpath
    system bin/"relevo", "install", "--root", app_home
    system bin/"relevo", "doctor", "--files-only", "--root", app_home
  end
end
