require 'buildsystems/pip'

class Py3_pystemmer < Pip
  description 'Snowball stemming algorithms, for information retrieval'
  homepage 'http://snowball.tartarus.org'
  version "3.2.1-#{CREW_PY_VER}"
  license 'BSD MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f3536c7674a0f1d9a1f280cb70b661c3d926927b93380264d1da4eab2b6cefe3',
     armv7l: 'f3536c7674a0f1d9a1f280cb70b661c3d926927b93380264d1da4eab2b6cefe3',
       i686: 'd4e35f6e639f6250554aaaa42ece9bedadcbb9c28b5ff067a7d94054e23af025',
     x86_64: 'a7958c34695ff2b767ae2ee7f983fa96b0c0b479a2a0bf386883c99d4846d3a0'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
