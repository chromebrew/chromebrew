require 'buildsystems/pip'

class Py3_virtualenv < Pip
  description 'Virtualenv is a Virtual Environment builder for Python.'
  homepage 'https://virtualenv.pypa.io/'
  version "21.16.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3772dd1e2ae7596b7f0ff81cdd1411f3df38db622b31c5cb0bac8d6e2cab9702',
     armv7l: '3772dd1e2ae7596b7f0ff81cdd1411f3df38db622b31c5cb0bac8d6e2cab9702',
       i686: '10523ab341aba38a1e7c03dd5767f076b5cabd31740766fa0621b3e8fef57d94',
     x86_64: 'b7a478fa8b0aa74f4f0f332f3bcc6fbcdece7cab80ae13248335348338d613d2'
  })

  depends_on 'py3_distlib'
  depends_on 'py3_platformdirs'
  depends_on 'py3_six'
  depends_on 'python3' => :logical

  no_source_build
end
