require 'buildsystems/pip'

class Py3_soupsieve < Pip
  description 'CSS selector library designed to be used with Beautiful Soup 4.'
  homepage 'https://github.com/facelessuser/soupsieve'
  version "4.1.6-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5e349c606b314ae5e3a16fcaa1c247bec141976c0eb8fc09c771b612e111a469',
     armv7l: '5e349c606b314ae5e3a16fcaa1c247bec141976c0eb8fc09c771b612e111a469',
       i686: '89b2c07155d806fa4d94e6c2a8b87c0b5870a3d54907ac5d29ef4fbda183a700',
     x86_64: '48843108651ee836427129b9e9925a84be8cc44b75a3ae38b69ee8419ca6617b'
  })

  depends_on 'python3' => :logical

  no_source_build
end
