require 'buildsystems/pip'

class Py3_nuitka < Pip
  description 'Nuitka is a Python to binary compiler written in Python. You feed it your Python app, it does a lot of clever things, and spits out an executable or extension module.'
  homepage 'https://nuitka.net/'
  version "4.4.4-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '67eee58702803078c2e1296088bb693703be9cd6775f4c6193c7270f5e6349ef',
     armv7l: '67eee58702803078c2e1296088bb693703be9cd6775f4c6193c7270f5e6349ef',
       i686: '2c3e09ec9ec08a0b1914ee4bdf0676d23488b5689c4c6610cebdfc5aaf2efa50',
     x86_64: 'a8aaf8111012ee83646dcf6e786119c2d0a7d0e13b16b43b1b79f238f565ba1b'
  })

  depends_on 'python3' => :logical

  no_source_build
end
