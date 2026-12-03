require 'buildsystems/pip'

class Py3_snowballstemmer < Pip
  description 'Snowball stemming library collection for Python'
  homepage 'https://snowballstem.org'
  version "3.1.1-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c34e6480a35dbbbb4640cada2fa55aa5448bdd53e386f5b7fafd7e256c9b8f40',
     armv7l: 'c34e6480a35dbbbb4640cada2fa55aa5448bdd53e386f5b7fafd7e256c9b8f40',
       i686: 'fe3c3f17cba0abbcb5552a9b4f3dbfb6bca83712c4804e9b1079a39860839ec7',
     x86_64: '93acc1b8d62510818db0f561426ad8b098d8d22fd5f9a0c161270af46602a3e1'
  })

  depends_on 'py3_pystemmer'
  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
