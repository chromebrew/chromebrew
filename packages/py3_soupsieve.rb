require 'buildsystems/pip'

class Py3_soupsieve < Pip
  description 'CSS selector library designed to be used with Beautiful Soup 4.'
  homepage 'https://github.com/facelessuser/soupsieve'
  version "4.1.4-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '64f10eba312232994d539cf4de1ecc5b8116e744962bbd3baeea35ad4b444d78',
     armv7l: '64f10eba312232994d539cf4de1ecc5b8116e744962bbd3baeea35ad4b444d78',
       i686: '04d8b17236a70581585485e141a89bdf300bd56e79106bdb52dd520e0994cea1',
     x86_64: 'c7a7ba7ff38594d13a5eecb7bbd0e6350c44b2df51f26987660b68b2b28375e0'
  })

  depends_on 'python3' => :logical

  no_source_build
end
