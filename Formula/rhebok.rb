class Rhebok < Formula
  desc "Local semantic search over your notes and past sessions for coding agents"
  homepage "https://github.com/Stellenbosch-Technologies/rhebok"
  url "https://github.com/Stellenbosch-Technologies/rhebok/releases/download/v0.2.1/rhebok-aarch64-apple-darwin.tar.gz"
  sha256 "cc386dafc33ff8aa2bb339c65725e6b2fc4ba80ea0d570eed5ee9075bff8e33d"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/Stellenbosch-Technologies/rhebok/releases/download/v0.2.1/rhebok-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e049742804bdd56593c11a98f241519ca250db7fd0e35e86e7410ed71b33e6ab"
    end
    on_arm do
      url "https://github.com/Stellenbosch-Technologies/rhebok/releases/download/v0.2.1/rhebok-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44ecc966d01512782c1fa9d95316a17f33cc5836e374160d969c63fb55e977f7"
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
