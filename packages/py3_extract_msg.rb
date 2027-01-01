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
    aarch64: 'b49a28c3f4892ea16a8abec112f698c6bbe6b7250b77e16b04487a2a7140675c',
     armv7l: 'b49a28c3f4892ea16a8abec112f698c6bbe6b7250b77e16b04487a2a7140675c',
       i686: '1991285514f2251d1815b98df4412ed54d5084bb09ac0d07213fa304060f8ec7',
     x86_64: '1b239a7f006017888c36f44763232345e55ce28f5af50d4c9530d9771ba0a6ad'
  })

  depends_on 'py3_imapclient'
  depends_on 'py3_olefile'
  depends_on 'py3_tzlocal'
  depends_on 'python3' => :logical

  no_source_build
end
