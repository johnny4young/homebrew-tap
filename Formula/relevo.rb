class Relevo < Formula
  desc "Multi-account AI session manager and workspace panels for Herdr Desktop"
  homepage "https://github.com/johnny4young/herdr-relevo"
  url "https://github.com/johnny4young/herdr-relevo/releases/download/v0.32.0/herdr-relevo-0.32.0.tar.gz"
  sha256 "75a8ef1050a7820e44ed0a6c4696ef987b564f065f9dfdfbb04a656c8093319d"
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
      Run `relevo install` to install or update Relevo's mods and layout in Herdr Desktop.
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
