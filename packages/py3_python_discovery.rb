require 'buildsystems/pip'

class Py3_python_discovery < Pip
  description 'Python interpreter discovery'
  homepage 'https://github.com/tox-dev/python-discovery'
  version "1.9.15-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '407042f09aa539b3bb4baaa5fc450c4ed078c4ce09ca087bf9f5b1a1b7d27675',
     armv7l: '407042f09aa539b3bb4baaa5fc450c4ed078c4ce09ca087bf9f5b1a1b7d27675',
       i686: 'ee4a82e68fbabe4f131423b15f453a564fbd41c7758c2256ae947c23614a2d57',
     x86_64: 'd0c68ee61eda03ad0063ea35a393d2671a5991766e8a2e06d0341b988c74864e'
  })

  depends_on 'python3' => :logical

  no_source_build
end
