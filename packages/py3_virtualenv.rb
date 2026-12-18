require 'buildsystems/pip'

class Py3_virtualenv < Pip
  description 'Virtualenv is a Virtual Environment builder for Python.'
  homepage 'https://virtualenv.pypa.io/'
  version "21.19.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '889562f298f08d9c06fee071811ab54af1a0c7bd4ce6ee34b79b13d8b8ed1201',
     armv7l: '889562f298f08d9c06fee071811ab54af1a0c7bd4ce6ee34b79b13d8b8ed1201',
       i686: '9b72b852264429c2220b81fa7545026add59bd6e631f5f5020290e50c44a7507',
     x86_64: '6ec41065dbdc000def1a82b9c17e501eae329e44e19dddc5f15917491285c2ab'
  })

  depends_on 'py3_distlib'
  depends_on 'py3_platformdirs'
  depends_on 'py3_six'
  depends_on 'python3' => :logical

  no_source_build
end
