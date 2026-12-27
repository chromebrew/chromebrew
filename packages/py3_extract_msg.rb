require 'buildsystems/pip'

class Py3_extract_msg < Pip
  description 'Extract-msg extracts emails and attachments saved in Microsoft Outlook\'s .msg files.'
  homepage 'https://github.com/mattgwwalker/msg-extractor/'
  version "0.60.0-#{CREW_PY_VER}"
  license 'GPL-3'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '56e49788c1b4994a2c74bf1155b37102023d34c8613695fb3b5de632385753ae',
     armv7l: '56e49788c1b4994a2c74bf1155b37102023d34c8613695fb3b5de632385753ae',
       i686: 'd7103f3da1dbd273fe8b58ee027bea6412965a7974d27b79ccd1ecb34c3c1159',
     x86_64: '6f3844ef09a3cd3eaeda88c76579710bff1f5200f990fc8c2678a10d07199eb4'
  })

  depends_on 'py3_imapclient'
  depends_on 'py3_olefile'
  depends_on 'py3_tzlocal'
  depends_on 'python3' => :logical

  no_source_build
end
