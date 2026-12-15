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
    aarch64: '7633635d43245e1dd8ec16f86f172d91bd7401845a2638649765b152df1e2b27',
     armv7l: '7633635d43245e1dd8ec16f86f172d91bd7401845a2638649765b152df1e2b27',
       i686: '5235b7ff01bc7b585b4dd83faadc2d2e2ce66ae8938e79ce18a94f0c5c746c6c',
     x86_64: 'a0d0e0a2219bba6b4d8b7164d265c1cfadc5d137951b98ca62e77e6ff466f2f0'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end
