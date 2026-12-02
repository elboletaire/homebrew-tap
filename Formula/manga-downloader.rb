class MangaDownloader < Formula
  desc "Download manga chapters from supported sites into CBZ, CBR, EPUB or PDF files"
  homepage "https://mangadownloader.cat/"
  version "28.0.0"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-arm64.tar.gz"
      sha256 "a5bb701fee8c9d7a9699f3ff8dd4ce072c8e30cf424c4fa1cc77bfee9543ebd8"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-amd64.tar.gz"
      sha256 "fd4823bc8d00a9fef3035bf1c007fc5ce163b40ff950550ba69e933a8b5ad461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-arm64.tar.gz"
      sha256 "782dc6edb7b0d58952f8dbe660d1a782e324f4b85871ae0a08f99eee30dafe6a"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-amd64.tar.gz"
      sha256 "2afb75b9131285724d9700bec63230d1d25cc1c26c5237070f6f6dc865b7a1ae"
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
