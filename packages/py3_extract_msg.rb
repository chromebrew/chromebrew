require 'buildsystems/pip'

class Py3_extract_msg < Pip
  description 'Extract-msg extracts emails and attachments saved in Microsoft Outlook\'s .msg files.'
  homepage 'https://github.com/mattgwwalker/msg-extractor/'
  version "0.59.0-#{CREW_PY_VER}"
  license 'GPL-3'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6afc7b20c07d7cc95c1554737974c31b1d1a261abc784717583096da630d1cf7',
     armv7l: '6afc7b20c07d7cc95c1554737974c31b1d1a261abc784717583096da630d1cf7',
       i686: '2fad75aa64328953edbb52a9b651f6e1902040c58d0428060801449435cd47a6',
     x86_64: '106c0e94030cc7e7afdd6385deca6deefa6d21e0ba3a1cde79c1320e5b4b21dd'
  })

  depends_on 'py3_imapclient'
  depends_on 'py3_olefile'
  depends_on 'py3_tzlocal'
  depends_on 'python3' => :logical

  no_source_build
end
