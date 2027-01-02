require 'buildsystems/pip'

class Py3_imagesize < Pip
  description 'Imagesize gets image size from png/jpeg/jpeg2000/gif file.'
  homepage 'https://github.com/shibukawa/imagesize_py/'
  version "2.0.3-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '89e34faf04cbac970326a899600744d390fa92e21c45867aae3ffb7bd6a719bb',
     armv7l: '89e34faf04cbac970326a899600744d390fa92e21c45867aae3ffb7bd6a719bb',
       i686: '2710d36f087aa33ab95085db654bbfb88c3cdddfe01b9b55d531504d39c96cb5',
     x86_64: 'c8668c729c1badc3a3892a7a1138c9c92bd81d29cd1fa3e3600821a724fc8b54'
  })

  depends_on 'python3' => :logical

  no_source_build
end
