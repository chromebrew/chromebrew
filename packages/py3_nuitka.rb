require 'buildsystems/pip'

class Py3_nuitka < Pip
  description 'Nuitka is a Python to binary compiler written in Python. You feed it your Python app, it does a lot of clever things, and spits out an executable or extension module.'
  homepage 'https://nuitka.net/'
  version "4.4.1-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4dd5d3cac487443d5b830f54c29f162caf1075e6cd8cf0d313b5bd0182181072',
     armv7l: '4dd5d3cac487443d5b830f54c29f162caf1075e6cd8cf0d313b5bd0182181072',
       i686: 'b5b73505efc61156e032cbf0c259404d4075d0941299b15bb7b3b7678da4be72',
     x86_64: '2fba8eadb3525e6e7a2c79dd54d263ee452753e03a64f32a30bdd7310af5b58e'
  })

  depends_on 'python3' => :logical

  no_source_build
end
