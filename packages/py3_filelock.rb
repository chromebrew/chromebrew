require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.3.3-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a732e264c2b3ba17e0f133d4048d2634263f55b09b9d23398ac2506db57fe6da',
     armv7l: 'a732e264c2b3ba17e0f133d4048d2634263f55b09b9d23398ac2506db57fe6da',
       i686: '1c28e4fb02b66f6a4d7d09037dc83d9d49d58b4b188281479b6e27b5c8464818',
     x86_64: 'aa4b2685907e9672deed087376b771a87284e53c29bab0184b7f94de3398cdfa'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end
