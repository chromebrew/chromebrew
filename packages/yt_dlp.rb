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
    aarch64: 'aff57e5e01c30d8e40d9912560506acbf4ffef5959b27b5647377550c5cedade',
     armv7l: 'aff57e5e01c30d8e40d9912560506acbf4ffef5959b27b5647377550c5cedade',
       i686: '0f700ea62d57b5ddfc8ce5c492d341ceda148ef7f8a064fb6aaa4b2ecb994d5c',
     x86_64: '508a86129a63cf3719bc6f6badbc0c3c85ba30330c5a62f9efaf590da0496e30'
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
