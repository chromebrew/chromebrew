require 'buildsystems/pip'

class Py3_gvdb < Pip
  description 'Python client for GVDB distributed vector database'
  homepage 'https://github.com/JonathanBerhe/gvdb'
  version "0.41.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9759d505ed776594897df5f41b87d3257b3d5d9b25c66867103b5f122644bffa',
     armv7l: '9759d505ed776594897df5f41b87d3257b3d5d9b25c66867103b5f122644bffa',
       i686: '9ac02c7e4632a5656411f790a9f10f44aa9b03c58d334a33ba8536080dfb1cf8',
     x86_64: '534e16db91cff49bd3a1bdd5694da4df91f4a5c01a3607af0801f6e7862bdf2d'
  })

  depends_on 'python3' => :logical

  no_source_build
end
