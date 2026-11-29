class MangaDownloader < Formula
  desc "Download manga chapters from supported sites into CBZ, CBR, EPUB or PDF files"
  homepage "https://mangadownloader.cat/"
  version "26.1.0"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-arm64.tar.gz"
      sha256 "93f6b87764cb2b5dbf735955a9351eba6f27e4e51169fca70b8b175eeb7fde1d"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-amd64.tar.gz"
      sha256 "5e6295f5ee473d55769fc945cf7f51e48c0d7d01f8963c8dddec748b05ad91fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-arm64.tar.gz"
      sha256 "c56a65cc722a4f6681e1525ae5bf46406264441f4b1365f0721a1bf10805a170"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-amd64.tar.gz"
      sha256 "d825bcf96de32e59e1e99ebb85199d461a55a0689f4eab7c8edbc246bebd6174"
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
