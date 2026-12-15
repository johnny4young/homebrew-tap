class Gos < Formula
  desc "Go Switch - install and switch Go versions in seconds"
  homepage "https://github.com/johnny4young/gos"
  url "https://github.com/johnny4young/gos/archive/refs/tags/v1.13.0.tar.gz"
  version "1.13.0"
  sha256 "c108eb8e9aa8aace8e9d7d657d60c7adf691913d23727749dbd882608f4f8121"
  license "MIT"

  def install
    bin.install "gos.sh" => "gos"
    bash_completion.install "completions/gos.bash" => "gos"
    zsh_completion.install "completions/gos.zsh" => "_gos"
    fish_completion.install "completions/gos.fish"
    man1.install "docs/gos.1"
  end

  test do
    assert_match "gos v#{version}", shell_output("#{bin}/gos version")
  end
end
