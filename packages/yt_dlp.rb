require 'buildsystems/pip'

class Yt_dlp < Pip
  description 'A fork of youtube-dl with additional features and patches'
  homepage 'https://github.com/yt-dlp/yt-dlp'
  version "2026.12.12-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1a433158cff9c3cd498b5c1ee091a391b13fd71fe5274f979e5e50d99b346d23',
     armv7l: '1a433158cff9c3cd498b5c1ee091a391b13fd71fe5274f979e5e50d99b346d23',
       i686: '2b25e953a0d5c069b9c18e702b240d817a13b05157fead3160a9bf18b80b63ec',
     x86_64: '1eb6b64c279efd33c10efd3820d22aebef8dd8ed09824a173c6ba056abd2f912'
  })

  depends_on 'py3_brotlicffi'
  depends_on 'py3_certifi'
  depends_on 'py3_hatchling'
  depends_on 'py3_mutagen'
  depends_on 'py3_pycryptodomex'
  depends_on 'py3_websockets'
  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build

  def self.postinstall
    ExitMessage.add "\nType 'yt-dlp' to get started.\n"
  end
end
