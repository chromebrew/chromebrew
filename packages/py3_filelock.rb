require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.7.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1ca4947ff087a6ac565d7beaab147e3cbb51321652877fc03afc862b7d3953b0',
     armv7l: '1ca4947ff087a6ac565d7beaab147e3cbb51321652877fc03afc862b7d3953b0',
       i686: '198ee42d1e2fb8cdfeaa55ee45f08a4224da6782b37fb906a7428cd0c15ef212',
     x86_64: '634e49661b0c595caa001f48c9789b7679eadf470b3949ff273d7fe6d5ab75bf'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end
