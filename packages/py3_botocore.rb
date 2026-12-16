require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.1-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7c3e4850e18dcde51f67ae58b7b2f2ab7dfe9769e14adeeed20317bd4331e1ad',
     armv7l: '7c3e4850e18dcde51f67ae58b7b2f2ab7dfe9769e14adeeed20317bd4331e1ad',
       i686: 'f8bb5b82526c27035cdfc1fc42a5f372d48f2f4101cb34f05c7f85bcb463fb17',
     x86_64: '85d6be8728da65aed17bb015a411be01297b6fc96464d360ba4da3e65b2ebac9'
  })

  depends_on 'python3' => :logical

  no_source_build
end
