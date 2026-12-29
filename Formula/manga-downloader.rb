class MangaDownloader < Formula
  desc "Download manga chapters from supported sites into CBZ, CBR, EPUB or PDF files"
  homepage "https://mangadownloader.cat/"
  version "30.1.0"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-arm64.tar.gz"
      sha256 "f72a674e4b59e1bcb2f5881e4b07c886f942aa83c578e8c47b7da78b2e954b5f"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-amd64.tar.gz"
      sha256 "0847b95dd23954418c8ea1461807fde2467fda9d621f49d4c999f6fe40136323"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-arm64.tar.gz"
      sha256 "97db1b4bc36dd587dc05742ea93e93ce7def5e9d1c422357385d250aa76022d7"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-amd64.tar.gz"
      sha256 "3b989bba33924bf7b222954c44dcbd0722a33715e89b8318e6b9672508fc3094"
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
