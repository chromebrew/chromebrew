require 'buildsystems/pip'

class Py3_pycryptodome < Pip
  description 'Pycryptodome is a cryptographic library for Python.'
  homepage 'https://www.pycryptodome.org/'
  version "4.7.0-#{CREW_PY_VER}"
  license 'BSD and public-domain'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f81c6d9feaefa3527fdccc186cd0789488e725aba991591fda45201f47eae9fa',
     armv7l: 'f81c6d9feaefa3527fdccc186cd0789488e725aba991591fda45201f47eae9fa',
       i686: '1216a08516171becc3b647da8131b93736966d1b0bdb93585d2a5d341b7c1784',
     x86_64: '6657f562428baaea8bbe88dd886d3e5cd2af6dc49c290e4d2ee829957c3aa292'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
