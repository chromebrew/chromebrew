require 'buildsystems/pip'

class Py3_python_discovery < Pip
  description 'Python interpreter discovery'
  homepage 'https://github.com/tox-dev/python-discovery'
  version "1.9.11-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e4f753110e9b328db497ce97c630037284d665d5021a7a139a41ecb6f41f4629',
     armv7l: 'e4f753110e9b328db497ce97c630037284d665d5021a7a139a41ecb6f41f4629',
       i686: '6e795ab2098f196bfe9b55386a697abd7ec83e3f390bad9c8da2933c2524e79e',
     x86_64: 'd9cb58a13b3f707c4b9a7a64013550405c10d99fa24f7a372418d470ddcddd36'
  })

  depends_on 'python3' => :logical

  no_source_build
end
