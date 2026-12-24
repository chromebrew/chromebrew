require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.8-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '18bcf11305dcd2f6c22f8b576cf0428ce5e9d093df6d4a7a26ecddd3f969b18d',
     armv7l: '18bcf11305dcd2f6c22f8b576cf0428ce5e9d093df6d4a7a26ecddd3f969b18d',
       i686: '773214a5a7a376862fb7ede661361ace3bf160d7f9b7cb541aaec47d4180f05c',
     x86_64: 'a9107143db1af5b5ed246325f060883ed3bc465e6d7e36a9b5ecd0183c35576f'
  })

  depends_on 'python3' => :logical

  no_source_build
end
