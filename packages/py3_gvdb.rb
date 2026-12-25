require 'buildsystems/pip'

class Py3_gvdb < Pip
  description 'Python client for GVDB distributed vector database'
  homepage 'https://github.com/JonathanBerhe/gvdb'
  version "0.38.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b83550799012f9eb95eb77c6842151d9d3956334fdc249c936768abd37d2f00c',
     armv7l: 'b83550799012f9eb95eb77c6842151d9d3956334fdc249c936768abd37d2f00c',
       i686: '509084a12f7bd8587b6c4ec74eab676ad36423fb423d60cd0d60c5706b16fa75',
     x86_64: '2fee27e9545d5f3547a1c387d03b582a48709013b49da4fe80e482d123f5612f'
  })

  depends_on 'python3' => :logical

  no_source_build
end
