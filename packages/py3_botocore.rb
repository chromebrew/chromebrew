require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.2-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6fb62a98a49f81b23becaa2b42087245cb0a336acefbbe9934c45d18b8af8db8',
     armv7l: '6fb62a98a49f81b23becaa2b42087245cb0a336acefbbe9934c45d18b8af8db8',
       i686: '5410e4996129449e7df66f0e998938a7cd8656c43da5d43bf43d36df7b88f907',
     x86_64: '03381c453b38d4f032263d897400d4d460406ca6fbbfd8f7d505b1fd9ad0ccde'
  })

  depends_on 'python3' => :logical

  no_source_build
end
