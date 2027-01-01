require 'buildsystems/pip'

class Py3_extract_msg < Pip
  description 'Extract-msg extracts emails and attachments saved in Microsoft Outlook\'s .msg files.'
  homepage 'https://github.com/mattgwwalker/msg-extractor/'
  version "0.60.2-#{CREW_PY_VER}"
  license 'GPL-3'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd47b1f082dfd0549f0613f6ac552b5e284eea81af7962d8c53699574688ba9c8',
     armv7l: 'd47b1f082dfd0549f0613f6ac552b5e284eea81af7962d8c53699574688ba9c8',
       i686: '864acae101736604d142fa0ced0483bac504a429efbd98d6de2a3fc93e416f8b',
     x86_64: '5b2e6b12bdfcc12cadbadc0e97907fd29f69baf1d665b50f36431116ce93b449'
  })

  depends_on 'py3_imapclient'
  depends_on 'py3_olefile'
  depends_on 'py3_tzlocal'
  depends_on 'python3' => :logical

  no_source_build
end
