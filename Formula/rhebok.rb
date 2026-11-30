class Rhebok < Formula
  desc "Local semantic search over your notes and past sessions for coding agents"
  homepage "https://github.com/Stellenbosch-Technologies/rhebok"
  url "https://github.com/Stellenbosch-Technologies/rhebok/releases/download/v0.2.4/rhebok-aarch64-apple-darwin.tar.gz"
  sha256 "6956c5bddce4706be56ef92b172acef50e05507e31ba7e7f4f5b849ca39a8b13"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/Stellenbosch-Technologies/rhebok/releases/download/v0.2.4/rhebok-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e1c52bf8052d537be80ce49e26324c2a7b2523d237417971bee416d2924c85d"
    end
    on_arm do
      url "https://github.com/Stellenbosch-Technologies/rhebok/releases/download/v0.2.4/rhebok-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9d1fa0a049b25591c3611117b303063c6328bbfa2d9624f7e7c10b1160a09b7"
    end
  end

  def install
    bin.install "rhebok"
    prefix.install "LICENSE", "THIRD-PARTY-NOTICES.md"
  end

  def caveats
    <<~EOS
      Finish setting rhebok up. This registers its Claude Code plugin, offers to
      connect your other agents and downloads the embedding model:
        rhebok install

      On a Mac, rhebok install also places Rhebok.app in ~/Applications.
      rhebok needs Ollama running: https://ollama.com
      To update, run rhebok update: it runs brew upgrade rhebok, then rhebok install.
    EOS
  end

  test do
    assert_equal "rhebok #{version}", shell_output("#{bin}/rhebok --version").strip
    assert_path_exists prefix/"LICENSE"
    assert_path_exists prefix/"THIRD-PARTY-NOTICES.md"
  end
end
