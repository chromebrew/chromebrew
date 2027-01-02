require 'buildsystems/pip'

class Py3_pycparser < Pip
  description 'PyCParser is a complete C99 parser in pure Python.'
  homepage 'https://github.com/eliben/pycparser/'
  version "3.13-#{CREW_PY_VER}"
  license 'BSD-3'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '01a37026b2bf54814178cb254ce68d943d572f028b35447b84a9ef4b1c3377f3',
     armv7l: '01a37026b2bf54814178cb254ce68d943d572f028b35447b84a9ef4b1c3377f3',
       i686: 'f5fbe0034e80472fb31e5ad2d1ba85870e9c7c6ee38386bf46869bdca29e45e9',
     x86_64: 'd7fc0465e2e4c74a0ae259eeecb2925a1df80cfcfb2d82579b112e3e7ffc7344'
  })

  depends_on 'python3' => :logical

  no_source_build
end
