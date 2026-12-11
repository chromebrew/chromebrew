require 'buildsystems/pip'

class Py3_nuitka < Pip
  description 'Nuitka is a Python to binary compiler written in Python. You feed it your Python app, it does a lot of clever things, and spits out an executable or extension module.'
  homepage 'https://nuitka.net/'
  version "4.4.2-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '01f3e38bd01dc4dd5a7a1b07f54b5bc663711cadecb866fcffc6d5a8e211831a',
     armv7l: '01f3e38bd01dc4dd5a7a1b07f54b5bc663711cadecb866fcffc6d5a8e211831a',
       i686: '388245ffee02fb3bb48107f193c29fdf21480be6300c6db8b6247822dc04f5ad',
     x86_64: 'a15f1cd304c545c587184e73acaa9e9941a7b1daab03ecf4e3adcfeec83e43f0'
  })

  depends_on 'python3' => :logical

  no_source_build
end
