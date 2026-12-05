require 'buildsystems/pip'

class Py3_cryptography < Pip
  description 'Cryptography provides cryptographic recipes and primitives to Python developers.'
  homepage 'https://cryptography.io/'
  version "51.0.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a8e02ddf6e9d3e240891fe3fee26cadf3eaee55f8dc573f54ef0896ebc2c1367',
     armv7l: 'a8e02ddf6e9d3e240891fe3fee26cadf3eaee55f8dc573f54ef0896ebc2c1367',
       i686: 'a92c5f7737c9ecb2765c9b559d175c4a1a70a823405a7cc47e7f22194682d38a',
     x86_64: 'ea784956289be348b4b5d2d737a0231fb71158506f4246eacb239a5a2e302f01'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
  depends_on 'py3_cffi' => :library
  depends_on 'py3_pycparser' => :build
  depends_on 'py3_typing_extensions' => :library
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
end
