require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.4.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '45c32a47dbc49b761f530e284de420e3026b81caf03366f09962491060ba4770',
     armv7l: '45c32a47dbc49b761f530e284de420e3026b81caf03366f09962491060ba4770',
       i686: '9429835601fdfd7dfa9ee6793034a78ae59783a2bffb8b065e99b89868f5edac',
     x86_64: '95e74fa225f9819d4829223d8a302ea3b13f909416a143f51f30d91fc8e43c77'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end
