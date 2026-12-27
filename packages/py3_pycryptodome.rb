require 'buildsystems/pip'

class Py3_pycryptodome < Pip
  description 'Pycryptodome is a cryptographic library for Python.'
  homepage 'https://www.pycryptodome.org/'
  version "4.8.1-#{CREW_PY_VER}"
  license 'BSD and public-domain'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5463ec0772f14ec18211b7a222ba216cae6f218d0e284104682b983670363c90',
     armv7l: '5463ec0772f14ec18211b7a222ba216cae6f218d0e284104682b983670363c90',
       i686: '560114a84fe1668c69169410cb3495897646dba19d448e06edfd2977396cea09',
     x86_64: '882f6cec01a12de1de860f560b5a4dd190a47b64cba191873208ecb207a251aa'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
