class MangaDownloader < Formula
  desc "Download manga chapters from supported sites into CBZ, CBR, EPUB or PDF files"
  homepage "https://mangadownloader.cat/"
  version "26.0.0"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-arm64.tar.gz"
      sha256 "dd421abf6bdf081d9cfecc13b1b2b3737731f0145454d933c1bc1e7d7f3871ba"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-amd64.tar.gz"
      sha256 "c0387d5d7fd1121293c6d10e2f1e53e7a2b40f88e2b8fee36c60824cb668dd1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-arm64.tar.gz"
      sha256 "859ce49b91313286d4f77fcd4f20933e7c4e5f03ec761e5ba691dee2a7ed4221"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-amd64.tar.gz"
      sha256 "8897515cd06d79230e32358798ba4bae909c1bf0ef544df222fbe48dd02a3076"
    end
  end

  def install
    bin.install "manga-downloader"
    generate_completions_from_executable(bin/"manga-downloader", "completion")
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/manga-downloader --help")
    assert_match "manga-downloader", shell_output("#{bin}/manga-downloader completion bash")
  end
end
