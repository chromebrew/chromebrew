require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.6.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e45e197e7a7a21b9b60be1bec2cf1dfaa1e027aecf756d5eda9b070536e347de',
     armv7l: 'e45e197e7a7a21b9b60be1bec2cf1dfaa1e027aecf756d5eda9b070536e347de',
       i686: 'e6578fb4144782b08149aef1fa2279c85ba6f75d220bedab1997788727c0ee03',
     x86_64: 'be4dce3fb88525ce18049361da6fdd2aac24c7c64079d893a53cc1f8e2ee21f0'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end
