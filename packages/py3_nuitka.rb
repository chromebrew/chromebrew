require 'buildsystems/pip'

class Py3_nuitka < Pip
  description 'Nuitka is a Python to binary compiler written in Python. You feed it your Python app, it does a lot of clever things, and spits out an executable or extension module.'
  homepage 'https://nuitka.net/'
  version "4.5.2-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6b0d9fe17b246b26815c41d91a519b156cd3e1adb60b35243a81434ff1ed2779',
     armv7l: '6b0d9fe17b246b26815c41d91a519b156cd3e1adb60b35243a81434ff1ed2779',
       i686: '26d0e5aaa51cf1aae5fe46176e88362310832473c6a9c8c62114d57b532d2a08',
     x86_64: '68ebc94d1d20db45a8027c38a453d9fb43528788140c40a613b5d92c667ed1b9'
  })

  depends_on 'python3' => :logical

  no_source_build
end
