require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.7-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '26e8a20b94992e57695fda12576427cf0d323aac97c51c84b9defd96aaa8ce29',
     armv7l: '26e8a20b94992e57695fda12576427cf0d323aac97c51c84b9defd96aaa8ce29',
       i686: 'ac08d2fd23c1d889ca5f7e22420f4f669309d9f1a439c8e8cf3f98af92547d70',
     x86_64: '0c8d23b291525d2b09f5888fc25b1721c020de293627f4d6ab942ece2379c5e2'
  })

  depends_on 'python3' => :logical

  no_source_build
end
