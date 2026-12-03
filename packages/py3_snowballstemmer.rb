require 'buildsystems/pip'

class Py3_snowballstemmer < Pip
  description 'Snowball stemming library collection for Python'
  homepage 'https://snowballstem.org'
  version "3.2.1-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1fd15760e34582af67b5bb87febc96686b34e8eb19c01287b9ebc722a208ef51',
     armv7l: '1fd15760e34582af67b5bb87febc96686b34e8eb19c01287b9ebc722a208ef51',
       i686: '84c67e1fede28a25cc7d460c3f8a942990a5f628c4fdb2c5d5dd4e629db38ce4',
     x86_64: 'd2bb322806463eb7531fdc287f67839bf850b273f0fc5d4001d9c523cbc3ae7f'
  })

  depends_on 'py3_pystemmer'
  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
