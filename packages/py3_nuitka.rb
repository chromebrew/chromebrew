require 'buildsystems/pip'

class Py3_nuitka < Pip
  description 'Nuitka is a Python to binary compiler written in Python. You feed it your Python app, it does a lot of clever things, and spits out an executable or extension module.'
  homepage 'https://nuitka.net/'
  version "4.5.1-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'acc4f2b2c571684a3e348b85a573481491c39ccbcf9fe8085a6a0e05a978d9fe',
     armv7l: 'acc4f2b2c571684a3e348b85a573481491c39ccbcf9fe8085a6a0e05a978d9fe',
       i686: 'ed1c998b02516e92e0472ae04f67d83d0efd608566ba9f72181c0555c141404d',
     x86_64: 'b48e94376e676ad103f166eafccd40cbd8c81615001408f801c2a69907901ef2'
  })

  depends_on 'python3' => :logical

  no_source_build
end
