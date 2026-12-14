require 'buildsystems/pip'

class Py3_pycryptodome < Pip
  description 'Pycryptodome is a cryptographic library for Python.'
  homepage 'https://www.pycryptodome.org/'
  version "4.8.0-#{CREW_PY_VER}"
  license 'BSD and public-domain'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'da3450c101ed97c2102baa2b1069bdbc9fc6ae51e1dff55fa98fb44d41e6f7d0',
     armv7l: 'da3450c101ed97c2102baa2b1069bdbc9fc6ae51e1dff55fa98fb44d41e6f7d0',
       i686: '267a02cc2b1cfbcc52cd809eeb17af973bb5ec7d37315f6ad485381a90dd9bca',
     x86_64: 'd62f685b40170df21d87157b0abcb5f87d485b93eb23c4ecb926092642c61361'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
