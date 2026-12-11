require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.5.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '59773160dec51972214a31dc47ec4adda411418fb75b9e1793ecacc1356577c2',
     armv7l: '59773160dec51972214a31dc47ec4adda411418fb75b9e1793ecacc1356577c2',
       i686: '057131d812af4268a6225aa1a72510167c9fbf4c985445dfd8d1ec15c3395b0c',
     x86_64: '3d3f3d1b497986bc14a8acfc5fcb578ef4676369922356e6186bfde7c17221c0'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end
