require 'buildsystems/pip'

class Py3_platformdirs < Pip
  description 'A small Python package for determining appropriate platform-specific dirs.'
  homepage 'https://pypi.org/project/platformdirs'
  version "4.16.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9dec0a93c7c3f6b716ca99c838830239c1a9a19499f0441dd7eaba8155e27da1',
     armv7l: '9dec0a93c7c3f6b716ca99c838830239c1a9a19499f0441dd7eaba8155e27da1',
       i686: '8327e0f73e3e02d27c2344fdcfd13f70e326f00f444440451ea13ea4e6aa7d1f',
     x86_64: '34d91399bc0761f2b9351c3c7f3fab67a04165d4bc262e64c539f0022275b8b7'
  })

  depends_on 'python3' => :logical

  no_source_build
end
