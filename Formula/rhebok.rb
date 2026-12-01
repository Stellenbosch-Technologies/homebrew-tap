class Rhebok < Formula
  desc "Local semantic search over your notes and past sessions for coding agents"
  homepage "https://github.com/Stellenbosch-Technologies/rhebok"
  url "https://github.com/Stellenbosch-Technologies/rhebok/releases/download/v0.3.0/rhebok-aarch64-apple-darwin.tar.gz"
  sha256 "96d5d4610e82a8c5aa3ad90868a53607374d820c4f033013c0dd304c908ffe10"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/Stellenbosch-Technologies/rhebok/releases/download/v0.3.0/rhebok-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43aa0b3319ed3ef386a6c34d50bf6f65549caa8c192296fa642ae7cce520fa28"
    end
    on_arm do
      url "https://github.com/Stellenbosch-Technologies/rhebok/releases/download/v0.3.0/rhebok-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9364d509202da4352e64c9a73fb48b39a6efa06477dc44ee1e615c95ec6eeff1"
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
