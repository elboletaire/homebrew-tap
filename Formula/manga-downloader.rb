class MangaDownloader < Formula
  desc "Download manga chapters from supported sites into CBZ, CBR, EPUB or PDF files"
  homepage "https://mangadownloader.cat/"
  version "29.0.0"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-arm64.tar.gz"
      sha256 "3977de16294f9aba1148bdba54e63a054532ad1684b930b5545826f94c2826d1"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-darwin-amd64.tar.gz"
      sha256 "42864ff4ee44bfe7585abe9d14311bfd3ce174b03207a8961f2f26450aa8dc53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-arm64.tar.gz"
      sha256 "c6352e5660992cd0b2e2e6d09f3277202f5eda8a7903774ef80cc38ab6d93f3b"
    end
    on_intel do
      url "https://github.com/elboletaire/manga-downloader/releases/download/v#{version}/manga-downloader-v#{version}-linux-amd64.tar.gz"
      sha256 "cd44d757fbcee4c2a4662b73d21051be3f0294a5e47b2fce18171f8d00e516a9"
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
